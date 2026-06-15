From: "serika12345" <serika12345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghidra: Darwin app bundle fails from /Applications/Nix Apps due to copied ghidraRun symlink
Date: Mon, 15 Jun 2026 04:38:38 +0000
Message-ID: <531872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531872
X-GitHub-Login: serika12345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`pkgs.ghidra` exposes a generated Darwin app bundle, but launching it from nix-darwin's `/Applications/Nix Apps` fails.

The app executable in the package output is a symlink back to the package's `bin/ghidra` target:

```console
$ ls -la /nix/store/03drk8lsr0zf38kcizrzca02skzddmi6-ghidra-12.0.2/Applications/Ghidra.app/Contents/MacOS/Ghidra
lrwxr-xr-x  1 root  wheel  32 Jan  1  1970 .../Ghidra -> ../../../../lib/ghidra/ghidraRun
```

That works while the bundle remains inside the package output. However, nix-darwin installs apps into `/Applications/Nix Apps` with `rsync --copy-unsafe-links`, so this symlink is copied as a regular file. Once copied, `ghidraRun` resolves `SCRIPT_DIR` from `$0` as `/Applications/Nix Apps/Ghidra.app/Contents/MacOS` and then tries to run `support/launch.sh` relative to that directory, which does not exist in the bundle.

```console
$ /Applications/Nix\ Apps/Ghidra.app/Contents/MacOS/Ghidra
/Applications/Nix Apps/Ghidra.app/Contents/MacOS/Ghidra: line 19: /Applications/Nix Apps/Ghidra.app/Contents/MacOS/support/launch.sh: No such file or directory
```

The copied app bundle contains only:

```console
/Applications/Nix Apps/Ghidra.app
/Applications/Nix Apps/Ghidra.app/Contents
/Applications/Nix Apps/Ghidra.app/Contents/MacOS
/Applications/Nix Apps/Ghidra.app/Contents/MacOS/Ghidra
/Applications/Nix Apps/Ghidra.app/Contents/Resources
/Applications/Nix Apps/Ghidra.app/Contents/Resources/ghidra.icns
/Applications/Nix Apps/Ghidra.app/Contents/Info.plist
```

This may be specific to packages whose generated Darwin app launcher symlink points outside the `.app` bundle to a script that is not relocatable after nix-darwin copies the bundle.

## Steps to reproduce

1. Use nix-darwin on `aarch64-darwin`.
2. Add `pkgs.ghidra` to `environment.systemPackages`.
3. Run `darwin-rebuild switch`.
4. Open `/Applications/Nix Apps/Ghidra.app`, or run `/Applications/Nix\ Apps/Ghidra.app/Contents/MacOS/Ghidra`.

## Expected behavior

Ghidra launches from Finder / `open` / the copied `.app` bundle.

## Actual behavior

The app exits immediately. Running the executable directly shows:

```console
/Applications/Nix Apps/Ghidra.app/Contents/MacOS/Ghidra: line 19: /Applications/Nix Apps/Ghidra.app/Contents/MacOS/support/launch.sh: No such file or directory
```

## Additional context

Relevant package details:

- `pkgs/tools/security/ghidra/default.nix` installs Ghidra under `$out/lib/ghidra`.
- `postFixup` creates `$out/bin/ghidra -> $out/lib/ghidra/ghidraRun`.
- The generated desktop file has `Exec=ghidra`.
- `write-darwin-bundle` creates `Contents/MacOS/Ghidra` as a symlink to the resolved executable.
- After symlink normalization, the store bundle has `Contents/MacOS/Ghidra -> ../../../../lib/ghidra/ghidraRun`.

Possible fix directions:

- Make Ghidra's Darwin app executable a wrapper that directly executes `$out/lib/ghidra/ghidraRun`, preserving the package-output path after nix-darwin copies the app bundle.
- Add a Ghidra-specific `X-macOS-Exec` wrapper if that is the intended hook for generated Darwin bundles.
- Or adjust the generated Darwin bundle machinery so app executables that target files outside the `.app` remain usable when copied by nix-darwin.

## Metadata

```console
$ nix --version
nix (Nix) 2.31.3

$ sw_vers
ProductName:    macOS
ProductVersion: 26.5.1
BuildVersion:   25F80

$ uname -m
arm64
```

nixpkgs input:

```text
NixOS/nixpkgs bcc4a9d9533c033d806a46b37dc444f9b0da49dd
```

Ghidra version: `12.0.2`

Maintainers listed for `ghidra`: @ck3d, @GovanifY, @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/531872
