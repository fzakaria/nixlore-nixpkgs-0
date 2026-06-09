From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makePythonWriter: remove a useless (and incorrect) check
Date: Tue, 09 Jun 2026 21:00:48 +0000
Message-ID: <521741.c4663981590@nixpkgs.nixlore.dev>
In-Reply-To: <521741@nixpkgs.nixlore.dev>
References: <521741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521741#issuecomment-4663981590
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I have updated nixpkgs input and a lot of packages just won't build because of insecure packages `pypy2.7-setuptools-44.0.0` and `pypy2.7-pip-20.3.4`.
As an example, I'll put the trace from `mdbook` package at the end.

After an hour of digging in here's what I found: the dependency chain is: `mdbook` -> `rustPlatform.buildRustPackage` -> `cargoDeps` -> `fetchCargoVendor` -> `fetch-cargo-vendor-util` -> `writers.writePython3Bin` -> `pkgs.pypy2Packages` comparison.

Relevant spots:

- [build-rust-package/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/build-rust-package/default.nix#L104): `cargoDeps` calls `fetchCargoVendor`.
- [fetch-cargo-vendor.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/fetch-cargo-vendor.nix#L40): `fetch-cargo-vendor-util` is created with `writers.writePython3Bin`.
- [fetch-cargo-vendor.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/fetch-cargo-vendor.nix#L116): that util is added to `nativeBuildInputs` of the `-vendor` derivation.
- [scripts.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/writers/scripts.nix#L1195): `writePython3Bin` evaluates:
```nix
if pythonPackages != pkgs.pypy2Packages || pythonPackages != pkgs.pypy3Packages then
```
That comparison is the culprit I think. It compares whole Python package scopes, so evaluating `python3Packages != pkgs.pypy2Packages` can force attributes inside `pypy2Packages`. One of those attributes is:
- [python-packages.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix#L995): `args = callPackage ../development/python-modules/args { };`
- [args/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/args/default.nix#L7): `args` is a Python package using setuptools.

For `pypy2Packages.args`, that becomes `pypy2.7-args-0.1.0`, whose Python 2 build machinery pulls `pypy2.7-setuptools-44.0.0`, which are now insecure.

As already mentioned in https://github.com/NixOS/nixpkgs/issues/468459, the condition is always true. Moreover, replacing `||` with `&&` will still keep an expensive package-scope comparison.

I suggest eliminating this condition entirely, leaving only
```nix
interpreter =
  if libraries == [ ] then
    python.interpreter
  else if lib.isFunction libraries then
    (python.withPackages libraries).interpreter
  else
    (python.withPackages (ps: libraries)).interpreter;
```
mdbook trace
… while evaluating derivation 'mdbook-0.5.2'
         whose name attribute is located at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'cargoDeps' of derivation 'mdbook-0.5.2'
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/build-support/rust/build-rust-package/default.nix:104:7:
          103|
          104|       cargoDeps =
             |       ^
          105|         if cargoVendorDir != null then

       … while calling the 'getAttr' builtin
         at «nix-internal»/derivation-internal.nix:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'mdbook-0.5.2-vendor'
         whose name attribute is located at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'nativeBuildInputs' of derivation 'mdbook-0.5.2-vendor'
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/stdenv/generic/make-derivation.nix:719:11:
          718|           depsBuildBuild = buildBuildOutputs;
          719|           nativeBuildInputs = buildHostOutputs;
             |           ^
          720|           depsBuildTarget = buildTargetOutputs;

       … while calling the 'getAttr' builtin
         at «nix-internal»/derivation-internal.nix:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'fetch-cargo-vendor-util'
         whose name attribute is located at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'interpreter' of derivation 'fetch-cargo-vendor-util'
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/build-support/writers/scripts.nix:121:35:
          120|                 {
          121|                   inherit content interpreter;
             |                                   ^
          122|                   passAsFile = [ "content" ];

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/build-support/writers/scripts.nix:1195:11:
         1194|         interpreter =
         1195|           if pythonPackages != pkgs.pypy2Packages || pythonPackages != pkgs.pypy3Packages then
             |           ^
         1196|             if libraries == [ ] then

       … in the left operand of the OR (||) operator
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/build-support/writers/scripts.nix:1195:51:
         1194|         interpreter =
         1195|           if pythonPackages != pkgs.pypy2Packages || pythonPackages != pkgs.pypy3Packages then
             |                                                   ^
         1196|             if libraries == [ ] then

       … while evaluating the attribute 'outPath'
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/lib/customisation.nix:418:11:
          417|             drv.drvPath;
          418|           outPath =
             |           ^
          419|             assert condition;

       … while evaluating the attribute 'outPath'
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/lib/customisation.nix:418:11:
          417|             drv.drvPath;
          418|           outPath =
             |           ^
          419|             assert condition;

       … while calling the 'getAttr' builtin
         at «nix-internal»/derivation-internal.nix:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'pypy2.7-args-0.1.0'
         whose name attribute is located at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'nativeBuildInputs' of derivation 'pypy2.7-args-0.1.0'
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/stdenv/generic/make-derivation.nix:719:11:
          718|           depsBuildBuild = buildBuildOutputs;
          719|           nativeBuildInputs = buildHostOutputs;
             |           ^
          720|           depsBuildTarget = buildTargetOutputs;

       … while calling the 'getAttr' builtin
         at «nix-internal»/derivation-internal.nix:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'pip-install-hook'
         whose name attribute is located at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'pip-install-hook'
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/stdenv/generic/make-derivation.nix:729:11:
          728|           depsHostHostPropagated = propagatedHostHostOutputs;
          729|           propagatedBuildInputs = propagatedHostTargetOutputs;
             |           ^
          730|           depsTargetTargetPropagated = propagatedTargetTargetOutputs;

       … while evaluating the attribute 'out.outPath'
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/lib/customisation.nix:431:11:
          430|             drv.${outputName}.drvPath;
          431|           outPath =
             |           ^
          432|             assert condition;

       … in the condition of the assert statement
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/lib/customisation.nix:432:13:
          431|           outPath =
          432|             assert condition;
             |             ^
          433|             drv.${outputName}.outPath;

       … while evaluating the attribute 'handled'
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/stdenv/generic/check-meta.nix:742:9:
          741|         valid = "no";
          742|         handled = handle {
             |         ^
          743|           inherit attrs meta;

       … from call site
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/stdenv/generic/check-meta.nix:742:19:
          741|         valid = "no";
          742|         handled = handle {
             |                   ^
          743|           inherit attrs meta;

       … while calling 'handle'
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/stdenv/generic/check-meta.nix:679:5:
          678|   handle =
          679|     {
             |     ^
          680|       attrs,

       … while calling the 'seq' builtin
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/stdenv/generic/check-meta.nix:713:5:
          712|     # Give all warnings first, then error if any
          713|     builtins.seq (foldl' giveWarning null warnings) withError;
             |     ^
          714|

       … while calling the 'throw' builtin
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/stdenv/generic/check-meta.nix:701:13:
          700|           else
          701|             throw msg;
             |             ^
          702|

       error: Refusing to evaluate package 'pypy2.7-pip-20.3.4' in /nix/store/kxf3k5sdq5cbs13sm9w109p5m9lyzh7x-source/pkgs/development/misc/resholve/python2-modules/pip/default.nix:40 because it is marked as insecure
```
</details>
