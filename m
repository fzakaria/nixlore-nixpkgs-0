From: "Mowsoon" <Mowsoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aggregateModules: modules.cer misses external module certificates when an external module overrides an in-tree one
Date: Tue, 10 Nov 2026 00:18:10 +0000
Message-ID: <585798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585798
X-GitHub-Login: Mowsoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`aggregateModules` (`pkgs/os-specific/linux/kmod/aggregator.nix`) appends the kmodigest certificates of external modules to `modules.cer` by skipping the first `wc -l < modules.order` lines of `modules.dep`:
```sh
sed "1,$(wc -l < modules.order)d; s/\.ko.*/.ko.cer/" modules.dep \
    | xargs -d'\n' cat >> modules.cer
```
This assumes that `modules.dep` holds one line per in-tree module. When an external module overrides an in-tree module of the same name (installed under `updates/`, which depmod searches first), depmod lists only the override, so `modules.dep` has one in-tree line less per overridden module. The `sed` then skips that many external lines, and their certificates never reach `modules.cer`.

The lost certificates are the first N external lines, where N is the number of overridden in-tree modules, so unrelated external modules lose theirs too. On my machine, 29 out-of-tree mt76 modules installed under `updates/` override the in-tree mt76 drivers: only 5 of the 34 external certificates were merged, and `nvidia-uvm`, `nvidia-modeset` and `nvidia-drm` lost theirs although they override nothing.

The effect shows once `modules.cer` is inserted into the image with `linuxPackages.rebuildImage { modulesTree = ...; }`, as in `nixos/tests/kernel-module-verification.nix`: the affected modules fail signature verification, taint the kernel (`E`), and are refused under `module.sig_enforce=1` or kernel lockdown.

Overriding through `updates/` is also what the review of #578004 recommends for `it87`, `asus-ec-sensors` and `liquidtux`, so this case should become more common.

### Steps to reproduce

1. Save the reproducer below as `default.nix`. It rebuilds the in-tree `nls_iso8859-1` module as an external module installed under `updates/`, aggregates it with the kernel modules, and checks whether its certificate is in the merged `modules.cer`.
2. Run:
```sh
nix build -L --no-link --impure --expr 'import ./default.nix { nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/0bb2eedc20e4739f29e8045034f2828ad7054f8f.tar.gz"; }'
```
3. The log prints `FAIL: the certificate of the overriding module is missing from modules.cer`.

The merge code is unchanged on `master`.

### Minimal reproducer
```nix
{
  nixpkgs ? <nixpkgs>,
}:
let
  pkgs = import nixpkgs { };
  inherit (pkgs) lib linuxPackages;
  inherit (linuxPackages) kernel;

  override = linuxPackages.callPackage (
    {
      stdenv,
      kernel,
      kernelModuleMakeFlags,
    }:
    stdenv.mkDerivation {
      pname = "nls-iso8859-1-override";
      inherit (kernel) version src;
      nativeBuildInputs = kernel.moduleBuildDependencies;
      makeFlags = [
        "-C"
        "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
        "M=$(PWD)"
        "INSTALL_MOD_PATH=${placeholder "out"}"
        "INSTALL_MOD_DIR=updates"
      ]
      ++ kernelModuleMakeFlags;
      installTargets = [ "modules_install" ];
      preBuild = ''
        cd -- "$(mktemp -d)"
        cp "$NIX_BUILD_TOP/$sourceRoot/fs/nls/nls_iso8859-1.c" .
        printf 'obj-m = nls_iso8859-1.o\n' > Kbuild
      '';
    }
  ) { };

  tree = pkgs.aggregateModules [
    (lib.getOutput "modules" kernel)
    override
  ];
  dir = "lib/modules/${kernel.modDirVersion}";
in
pkgs.runCommand "aggregate-modules-cer-check" { } ''
  cert=$(find -L ${override}/${dir} -name '*.ko.cer')
  echo "external certificate: $cert"
  echo "modules.order lines: $(wc -l < ${tree}/${dir}/modules.order)"
  echo "modules.dep lines:   $(wc -l < ${tree}/${dir}/modules.dep)"
  if grep -qF -f <(od -An -tx1 -v "$cert" | tr -d ' \n') <(od -An -tx1 -v ${tree}/${dir}/modules.cer | tr -d ' \n'); then
    echo "PASS: the certificate of the overriding module is in modules.cer"
  else
    echo "FAIL: the certificate of the overriding module is missing from modules.cer"
  fi
  cd ${tree}/${dir}
  fixed=$(awk -F: 'NR == FNR { inTree[$0]; next } { path = $1; sub(/\.ko.*/, ".ko", path); if (!(path in inTree)) print path ".cer" }' modules.order modules.dep)
  echo "proposed fix selects: $fixed"
  if grep -qF -f <(od -An -tx1 -v "$cert" | tr -d ' \n') <(xargs -d'\n' cat <<< "$fixed" | od -An -tx1 -v | tr -d ' \n'); then
    echo "PASS with the proposed fix"
  else
    echo "FAIL with the proposed fix"
  fi
  touch $out
''
```
### Expected behaviour

`modules.cer` holds the certificate of every external module in the tree, whether or not it overrides an in-tree module.

### Screenshots

_No response_

### Relevant log output
```console
aggregate-modules-cer-check> external certificate: /nix/store/1r03sqimj9m9vjnqahspsjwvikh6v1v3-nls-iso8859-1-override-6.18.60/lib/modules/6.18.60/updates/nls_iso8859-1.ko.cer
aggregate-modules-cer-check> modules.order lines: 7294
aggregate-modules-cer-check> modules.dep lines:   7294
aggregate-modules-cer-check> FAIL: the certificate of the overriding module is missing from modules.cer
aggregate-modules-cer-check> proposed fix selects: updates/nls_iso8859-1.ko.cer
aggregate-modules-cer-check> PASS with the proposed fix
```
### Additional context

A possible fix selects the external modules by path instead of by line count: a `modules.dep` entry is external when its path is not in `modules.order`. A missing `.ko.cer` still makes `cat` fail, as today (#575192).
```diff
-        sed "1,$(wc -l < modules.order)d; s/\.ko.*/.ko.cer/" modules.dep \
-            | xargs -d'\n' cat >> modules.cer
+        awk -F: 'NR == FNR { inTree[$0]; next }
+          { path = $1; sub(/\.ko.*/, ".ko", path); if (!(path in inTree)) print path ".cer" }' \
+          modules.order modules.dep | xargs -d'\n' cat >> modules.cer
```
The reproducer checks this selection (`PASS with the proposed fix`). With the change applied to a copy of `aggregator.nix`, the merged `modules.cer` of the reproducer is the kernel `modules.cer` (1896440 bytes) plus the 260 bytes of the overriding module certificate. On my machine the selection gives the 34 external certificates. I work around the bug by building the certificate file from the kernel `modules.cer` plus every `*.ko.cer` of the tree before calling `rebuildImage`.

Disclosure, per the automation/AI policy: the analysis, the reproducer and this report were drafted with Claude Code (Claude Opus 5.5, Anthropic). I reviewed them, ran the reproducer, and confirmed the bug and the workaround on my own machine.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.14-zen1, NixOS, 26.11 (Zokor), 26.11.20261101.0bb2eed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/x85g4cmcjva68vjxn3wr5j3mabvx0jk4-source`

### Notify maintainers

@emilazy (author of 6bd7526, "aggregateModules: merge certificates from external modules")
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/585798
