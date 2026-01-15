From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?wrapPython_in_nativeBuildInputs_breaks_cross-compilation_(?= =?utf-8?q?=E2=89=8851_affected_packages)?=
Date: Thu, 15 Jan 2026 15:19:34 +0000
Message-ID: <480392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480392
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# `wrapPython` in `nativeBuildInputs` breaks cross-compilation

## Summary

When `python3Packages.wrapPython` is placed in `nativeBuildInputs`, cross-compilation fails because `wrapPythonPrograms` uses the build platform's Python interpreter and shell instead of the host platform's versions. This causes:

1. Python shebangs to reference the build platform's Python
2. Wrapper scripts to use the build platform's shell (bash)
3. `disallowedReferences` violations when cross-compiling

## Root Cause

When `python3Packages.wrapPython` is in `nativeBuildInputs`, it comes from the **build platform's** Python package set. The substitutions in `wrap.sh` (`@pythonHost@`, `@executable@`, etc.) are then all build platform references, even though the `wrapPythonPrograms` function runs during `postFixup` to wrap scripts intended for the **host platform**.

During the wrapping process:
1. `patchShebangs` correctly sets the host Python interpreter (e.g., armv7l)
2. `wrapPythonPrograms` then **incorrectly rewrites** it back to the build Python (e.g., x86_64)
3. The wrapper script created by `wrapProgram` uses `buildPackages.bash`

## Workaround:

Move `python3Packages.wrapPython` from `nativeBuildInputs` to `buildInputs`. This ensures `wrapPythonPrograms` uses the host platform's Python interpreter and shell when creating wrapper scripts.

This is counterintuitive because build-time tools typically belong in `nativeBuildInputs`, but `wrapPython` needs to be platform-aware to generate correct output for the target platform.

## Related Work

- PR https://github.com/NixOS/nixpkgs/pull/480390 : Fixes this issue for the `samba` package, but via a substitution instead of using `buildInputs`.

## Affected Packages

The following 51 packages in `pkgs/by-name/` have `python3Packages.wrapPython` in `nativeBuildInputs` and call `wrapPythonPrograms*` functions. All are affected by this cross-compilation issue:

- `arduino-mk`: @eyJhb
- `arubaotp-seed-extractor`: @fgaz
- `atop`: @7c6f434c
- `blueman`: no maintainers
- `bluez`: no maintainers
- `botamusique`: no maintainers
- `carla`: @minijackson
- `chiaki-ng`: @devusb
- `criu`: @thoughtpolice
- `cups-kyocera-3500-4500`: @me-and
- `cups-kyodialog`: @steveeJ
- `duplicity`: @corngood
- `fast-downward`: no maintainers
- `fio`: no maintainers
- `fvwm2`: @edanaher
- `fvwm3`: no maintainers
- `gdal`: @MarcWeber @dotlambda @imincik @autra @l0b0 @nh2 @nialov @sikmir @willcohen
- `gnome-pass-search-provider`: @lelgenio
- `gpsd`: @bjornfor
- `hexio`: no maintainers
- `hp2p`: @bzizou
- `ingen`: @t4ccer
- `itstool`: no maintainers
- `iwd`: @fpletz
- `jgmenu`: @romildo
- `john`: @offlinehacker @CherryKitten
- `jumpnbump`: @iblech
- `koboldcpp`: @maxstrid @FlameFlag
- `mininet`: @teto
- `mtprotoproxy`: no maintainers
- `neard`: no maintainers
- `networkmanager_dmenu`: @jensbin
- `omorfi`: @Lurkki14
- `openbox`: no maintainers
- `openvpn3`: @SCOTT-HAMILTON @JarvisCraft
- `powerdns-admin`: @Flakebi @zhaofengli
- `seafile-shared`: @schmittlauch
- `selinux-python`: @RossComputerGuy @numinit
- `selinux-sandbox`: @RossComputerGuy
- `spdk`: no maintainers
- `speechd`: @berce @jtojnar
- `throttled`: no maintainers
- `tuned`: @getchoo
- `uget-integrator`: @romildo
- `uhd`: @bjornfor @fpletz @tomberek @doronbehar
- `vdo`: no maintainers
- `weather`: @matthiasbeyer
- `xfce4-dockbarx-plugin`: @bobby285271 @romildo @muscaln
- `xtf`: @CertainLach @SigmaSquadron @hehongbo @digitalrane
- `yaml-merge`: no maintainers
- `zpool-iostat-viz`: @ju1m

**Note**: This search was limited to `pkgs/by-name/` only. There may be additional affected packages elsewhere in nixpkgs.

### How this list was generated

```bash
for file in $(grep -l "wrapPython" pkgs/by-name/**/package.nix); do
  if grep -A 10 "nativeBuildInputs" "$file" | grep -q "wrapPython"; then
    if grep -q "wrapPythonProgram" "$file"; then
      # Extract attribute name from path like pkgs/by-name/ar/arduino-mk/package.nix
      attr=$(echo "$file" | sed 's|pkgs/by-name/../\([^/]*\)/.*|\1|')
      echo -n "- \`$attr\`: "

      # Get maintainer github handles
      maintainers=$(nix eval --json ".#${attr}.meta.maintainers" 2>/dev/null | jq -r '.[]?.github // empty' 2>/dev/null | tr '\n' ' ')

      if [ -z "$maintainers" ]; then
        echo "no maintainers"
      else
        # Format as @github mentions
        for m in $maintainers; do
          echo -n "@$m "
        done
        echo ""
      fi
    fi
  fi
done
```

## Reproduction

```bash
nix why-depends --precise -f. pkgsCross.armv7l-hf-multiplatform.{mtprotoproxy,buildPackages.runtimeShellPackage.out}
```

OTH, the following doesn't show a dependence:

```sh
nix why-depends --precise -f. pkgsCross.armv7l-hf-multiplatform.{fio,buildPackages.runtimeShellPackage.out}
```

## Documentation

PR #479311 adds comprehensive documentation to `doc/languages-frameworks/python.section.md` explaining:
- When and how to use `wrapPythonPrograms` correctly
- Why `wrapPython` must be in `buildInputs` for cross-compilation
- Alternative approaches using `python.withPackages`

## Action Items

- [x] Fix `samba` package (PR https://github.com/NixOS/nixpkgs/pull/480390)
- [ ] Create test case (PR https://github.com/NixOS/nixpkgs/pull/480390)
- [ ] Figure out why is `fio` acting differently from `mtprotoproxy`
- [ ] Search for affected packages outside `pkgs/by-name/`
- [ ] Consider fixing `wrap.sh` to handle cross-compilation automatically

## Questions

1. Should we add a linter/check to catch this pattern in CI?
2. Should we consider modifying `wrap.sh` to automatically detect cross-compilation and use the correct platform references?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480392
