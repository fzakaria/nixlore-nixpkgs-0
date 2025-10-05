From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix compiler-rt builds for Android
Date: Sun, 05 Oct 2025 20:56:04 +0000
Message-ID: <431477.c3369323832@nixpkgs.nixlore.dev>
In-Reply-To: <431477@nixpkgs.nixlore.dev>
References: <431477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431477#issuecomment-3369323832
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My notes while trying to rebase this on master:

Commit that introduced merge conflict: 791fe23b635b4b62182129a2d623f3f713a97478 (drop LLVM 13)
Commit that introduced infinite recursion: 26d61f3fdc690a767fec993e3929d7233bdd91ea (upgrade Linux PAM, added `systemdLibs` dependency, PR said "To not get infinite recursion, PAM was first stripped from systemdMinimal, then systemdMinimal was used as logind lib.")

I'll mention @LordGrimmauld in case he has any ideas

Did not fix it: 3c3c1f56ce0202fc01dfa649126fc2c4a363f91e. `withNspawn` should be false, because we don't use anything other than `systemdLibs` below.

Not even my fault because the infinite recursion occurs on master. Seems that only `aarch64-android` is affected.

`pkgsCross.aarch64-android.llvmPackages.compiler-rt-libc.name`
`pkgsCross.aarch64-android.stdenv.cc.libc`

Stack trace
```
error:
       … while evaluating the attribute 'llvmPackages.clang'
         at /home/axel/dev/nixpkgs2/pkgs/development/compilers/llvm/common/default.nix:209:7:
          208|       # pick clang appropriate for package set we are targeting
          209|       clang =
             |       ^
          210|         if stdenv.targetPlatform.libc == null then

       … while evaluating the attribute 'clangUseLLVM'
         at /home/axel/dev/nixpkgs2/pkgs/development/compilers/llvm/common/default.nix:276:7:
          275|
          276|       clangUseLLVM = wrapCCWith (
             |       ^
          277|         rec {

       … from call site
         at /home/axel/dev/nixpkgs2/pkgs/development/compilers/llvm/common/default.nix:276:22:
          275|
          276|       clangUseLLVM = wrapCCWith (
             |                      ^
          277|         rec {

       … while calling 'wrapCCWith'
         at /home/axel/dev/nixpkgs2/pkgs/top-level/all-packages.nix:5990:5:
         5989|   wrapCCWith =
         5990|     {
             |     ^
         5991|       cc,

       … from call site
         at /home/axel/dev/nixpkgs2/pkgs/top-level/all-packages.nix:6012:5:
         6011|     }@extraArgs:
         6012|     callPackage ../build-support/cc-wrapper (
             |     ^
         6013|       let

[...]

       … while calling anonymous lambda
         at /home/axel/dev/nixpkgs2/pkgs/build-support/cc-wrapper/default.nix:8:1:
            7|
            8| {
             | ^
            9|   name ? "",

       … in the condition of the assert statement
         at /home/axel/dev/nixpkgs2/pkgs/build-support/cc-wrapper/default.nix:389:1:
          388| # Ensure bintools matches
          389| assert libc_bin == bintools.libc_bin;
             | ^
          390| assert libc_dev == bintools.libc_dev;

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'aarch64-bionic-prebuilt-ndk-release-r23'
         whose name attribute is located at /home/axel/dev/nixpkgs2/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'installPhase' of derivation 'aarch64-bionic-prebuilt-ndk-release-r23'
         at /home/axel/dev/nixpkgs2/pkgs/os-specific/linux/bionic-prebuilt/default.nix:100:3:
           99|
          100|   installPhase = ''
             |   ^
          101|     # copy the bionic headers

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'linux-headers-android-common-11-5.4'
         whose name attribute is located at /home/axel/dev/nixpkgs2/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'nativeBuildInputs' of derivation 'linux-headers-android-common-11-5.4'
         at /home/axel/dev/nixpkgs2/pkgs/stdenv/generic/make-derivation.nix:531:13:
          530|             depsBuildBuild = elemAt (elemAt dependencies 0) 0;
          531|             nativeBuildInputs = elemAt (elemAt dependencies 0) 1;
             |             ^
          532|             depsBuildTarget = elemAt (elemAt dependencies 0) 2;

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'rsync-3.4.1'
         whose name attribute is located at /home/axel/dev/nixpkgs2/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'buildInputs' of derivation 'rsync-3.4.1'
         at /home/axel/dev/nixpkgs2/pkgs/stdenv/generic/make-derivation.nix:534:13:
          533|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          534|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          535|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'fakeroot-1.37.1.2'
         whose name attribute is located at /home/axel/dev/nixpkgs2/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'buildInputs' of derivation 'fakeroot-1.37.1.2'
         at /home/axel/dev/nixpkgs2/pkgs/stdenv/generic/make-derivation.nix:534:13:
          533|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          534|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          535|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'libcap-2.76'
         whose name attribute is located at /home/axel/dev/nixpkgs2/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'buildInputs' of derivation 'libcap-2.76'
         at /home/axel/dev/nixpkgs2/pkgs/stdenv/generic/make-derivation.nix:534:13:
          533|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          534|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          535|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'linux-pam-1.7.1'
         whose name attribute is located at /home/axel/dev/nixpkgs2/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'buildInputs' of derivation 'linux-pam-1.7.1'
         at /home/axel/dev/nixpkgs2/pkgs/stdenv/generic/make-derivation.nix:534:13:
          533|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          534|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          535|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

[...]

       … while evaluating the attribute 'systemdLibs'
         at /home/axel/dev/nixpkgs2/pkgs/top-level/all-packages.nix:11132:3:
        11131|   };
        11132|   systemdLibs = systemdMinimal.override {
             |   ^
        11133|     pname = "systemd-minimal-libs";

       … from call site
         at /home/axel/dev/nixpkgs2/pkgs/top-level/all-packages.nix:11075:13:
        11074|
        11075|   systemd = callPackage ../os-specific/linux/systemd {
             |             ^
        11076|     # break some cyclic dependencies

       (7 duplicate frames omitted)

       … while calling anonymous lambda
         at /home/axel/dev/nixpkgs2/pkgs/os-specific/linux/systemd/default.nix:1:1:
            1| {
             | ^
            2|   stdenv,

       … from call site
         at /home/axel/dev/nixpkgs2/pkgs/os-specific/linux/systemd/default.nix:210:1:
          209| in
          210| stdenv.mkDerivation (finalAttrs: {
             | ^
          211|   inherit pname version;

[...]

       … from call site
         at /home/axel/dev/nixpkgs2/pkgs/os-specific/linux/systemd/default.nix:370:7:
          369|   ]
          370|   ++ (lib.optionals withLibBPF [
             |       ^
          371|     # breaks clang -target bpf; should be fixed to not use

[...]

       … from call site
         at /home/axel/dev/nixpkgs2/pkgs/os-specific/linux/systemd/default.nix:120:5:
          119|   withLibBPF ?
          120|     lib.versionAtLeast buildPackages.llvmPackages.clang.version "10.0"
             |     ^
          121|     # assumes hard floats

[...]

       … while evaluating the second argument passed to builtins.compareVersions

       … while evaluating the attribute 'llvmPackages.clang.version'
         at /home/axel/dev/nixpkgs2/pkgs/development/compilers/llvm/common/default.nix:209:7:
          208|       # pick clang appropriate for package set we are targeting
          209|       clang =
             |       ^
          210|         if stdenv.targetPlatform.libc == null then

       error: infinite recursion encountered
       at /home/axel/dev/nixpkgs2/pkgs/os-specific/linux/systemd/default.nix:120:24:
          119|   withLibBPF ?
          120|     lib.versionAtLeast buildPackages.llvmPackages.clang.version "10.0"
             |                        ^
          121|     # assumes hard floats
```
