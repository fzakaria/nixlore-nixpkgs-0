From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makePythonWriter: remove a useless (and incorrect) check
Date: Tue, 09 Jun 2026 21:42:02 +0000
Message-ID: <521741.c4664328001@nixpkgs.nixlore.dev>
In-Reply-To: <521741@nixpkgs.nixlore.dev>
References: <521741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521741#issuecomment-4664328001
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SandaruKasa I'm also surprised, probably something related has changed, forcing this check. Anyway, because of it half of my system won't build.

The check also somehow changes my host system (maybe evaluates packages with system set to wrong, idk). My system is `x86_64-linux`, however I get an error with the message that my `hostPlatform.system = "i686-linux"`:

Trace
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

       … in the condition of the assert statement
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/lib/customisation.nix:419:13:
          418|           outPath =
          419|             assert condition;
             |             ^
          420|             drv.outPath;

       … in the left operand of the OR (||) operator
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/development/interpreters/python/passthrufun.nix:46:17:
           45|                 valid value
           46|                 || throw "${name} should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set."
             |                 ^
           47|               ) { } value

       … from call site
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/development/interpreters/python/passthrufun.nix:45:17:
           44|               lib.extendDerivation (
           45|                 valid value
             |                 ^
           46|                 || throw "${name} should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set."

       … while calling 'valid'
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/development/interpreters/python/passthrufun.nix:40:13:
           39|           valid =
           40|             value: pythonPackages.hasPythonModule value || providesSetupHook value || lib.elem value exceptions;
             |             ^
           41|           func =

       … in the left operand of the OR (||) operator
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/development/interpreters/python/passthrufun.nix:40:84:
           39|           valid =
           40|             value: pythonPackages.hasPythonModule value || providesSetupHook value || lib.elem value exceptions;
             |                                                                                    ^
           41|           func =

       … in the left operand of the OR (||) operator
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/development/interpreters/python/passthrufun.nix:40:57:
           39|           valid =
           40|             value: pythonPackages.hasPythonModule value || providesSetupHook value || lib.elem value exceptions;
             |                                                         ^
           41|           func =

       … from call site
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/development/interpreters/python/passthrufun.nix:40:20:
           39|           valid =
           40|             value: pythonPackages.hasPythonModule value || providesSetupHook value || lib.elem value exceptions;
             |                    ^
           41|           func =

       … while calling 'hasPythonModule'
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/development/interpreters/python/python-packages-base.nix:132:21:
          131|   # Check whether a derivation provides a Python module.
          132|   hasPythonModule = drv: drv ? pythonModule && drv.pythonModule == python;
             |                     ^
          133|

       … in the right operand of the AND (&&) operator
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/pkgs/development/interpreters/python/python-packages-base.nix:132:45:
          131|   # Check whether a derivation provides a Python module.
          132|   hasPythonModule = drv: drv ? pythonModule && drv.pythonModule == python;
             |                                             ^
          133|

       … in the condition of the assert statement
         at «github:NixOS/nixpkgs/8c3cede7ddc26bd659d2d383b5610efbd2c7a16e?narHash=sha256-rppURzHviaQN131F%2BnLiLdGfcb0uCd9gGP0E5%2Biw9MI%3D»/lib/customisation.nix:419:13:
          418|           outPath =
          419|             assert condition;
             |             ^
          420|             drv.outPath;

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

       error: Refusing to evaluate package 'pypy-7.3.19' in /nix/store/kxf3k5sdq5cbs13sm9w109p5m9lyzh7x-source/pkgs/development/interpreters/python/pypy/default.nix:394 because it is not available on the requested hostPlatform:
         hostPlatform.system = "i686-linux"
         package.meta.platforms = [
           "aarch64-linux"
           "x86_64-linux"
           "aarch64-darwin"
           "x86_64-darwin"
         ]
         package.meta.badPlatforms = [ ]

UPD: just checked with latest nixpkgs commit and removed check — everything builds correctly.

UPD2: It seems that PR https://github.com/NixOS/nixpkgs/pull/516241 is the change causing this check to fire, at least for me.
