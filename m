From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodejs: clean up `checkFlags`
Date: Thu, 08 Oct 2026 20:18:35 +0000
Message-ID: <571858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571858
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove optionals for unsupported/EOL branches (i.e. Node.js <22 and x86_64-darwin)
- do not skip always passing tests

For reference, here's how I've checked which tests were still flaky
```nix
# Runs the tests listed in a nodejs derivation's CI_SKIP_TESTS against its
# already built binary, in the sandbox, without rebuilding node.
#   nix-build check-skipped-tests.nix [--arg nodejs '(import <nixpkgs> {}).nodejs-slim_22']
{
  pkgs ? import ./. { },
  v ? "24",
  nodejs? pkgs.lib.getAttr "nodejs-slim_${v}" pkgs,
  tests ? pkgs.lib.splitString "," (
    pkgs.lib.removePrefix "CI_SKIP_TESTS=" (
      pkgs.lib.findFirst (pkgs.lib.hasPrefix "CI_SKIP_TESTS=") "" nodejs.checkFlags
    )
  ),
  repeat ? "99",
}:
pkgs.stdenvNoCC.mkDerivation {
  name = "nodejs-${nodejs.version}-skipped-tests";
  inherit (nodejs) src patches;
  __darwinAllowLocalNetworking = true;
 
  nativeBuildInputs = [ nodejs.python ];
 
  dontConfigure = true;
  buildPhase = ''
    runHook preBuild
    export HOME=$TMPDIR
    paths=()
    for t in ${pkgs.lib.escapeShellArgs tests}; do
      f=$(cd test && find . -path ./fixtures -prune -o \( -name "$t.js" -o -name "$t.mjs" -o -name "$t.cjs" \) -print | head -n1)
      if [ -z "$f" ]; then echo "not found: $t"; continue; fi
      f=''${f#./}
      paths+=("''${f%.*}")
    done
    mkdir -p $out
    python3 tools/test.py --shell=${nodejs}/bin/node --mode=release -j $NIX_BUILD_CORES \
      --repeat ${repeat} -t 5 --flaky-tests=run -p tap --logfile $out/test.tap "''${paths[@]}" || true
    awk '/^ok / { print $3 }' $out/test.tap | sort | uniq -c | grep -F ' ${repeat} ' > $out/summary
    runHook postBuild
  '';
  dontInstall = true;
  dontFixup = true;
}
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571858
base-commit: 7eec75305ae0caca1029e99c2ca793657d36782f
