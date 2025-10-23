From: "dhirsch1138" <dhirsch1138@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lutris (mbedtls_2 dependency)
Date: Thu, 23 Oct 2025 19:34:41 +0000
Message-ID: <454995.c3438792725@nixpkgs.nixlore.dev>
In-Reply-To: <454995@nixpkgs.nixlore.dev>
References: <454995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454995#issuecomment-3438792725
X-GitHub-Login: dhirsch1138
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference : [25.05 pkgs/applications/misc/lutris/fhsenv.nix](https://github.com/NixOS/nixpkgs/blob/481cf557888e05d3128a76f14c76397b7d7cc869/pkgs/applications/misc/lutris/fhsenv.nix#L106)
` # Dolphin

     ...

      mbedtls_2    ### THIS RIGHT HERE
`


--show-trace of failed nixos-rebuild switch

Encountering this issue during switch attempts:
`       … while evaluating derivation 'lutris-0.5.19-fhsenv-rootfs'
         whose name attribute is located at /nix/store/58hq018zklzi0jyjfks7g4q02bckvp7j-source/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'exportReferencesGraph' of derivation 'lutris-0.5.19-fhsenv-rootfs'
         at /nix/store/58hq018zklzi0jyjfks7g4q02bckvp7j-source/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix:214:9:
          213|         __structuredAttrs = true;
          214|         exportReferencesGraph.graph = lib.concatMap (p: p.paths) allPaths;
             |         ^
          215|         inherit

       … while evaluating attribute 'graph'
         at /nix/store/58hq018zklzi0jyjfks7g4q02bckvp7j-source/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix:214:9:
          213|         __structuredAttrs = true;
          214|         exportReferencesGraph.graph = lib.concatMap (p: p.paths) allPaths;
             |         ^
          215|         inherit

       … while evaluating list element at index 86
         at /nix/store/58hq018zklzi0jyjfks7g4q02bckvp7j-source/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix:214:9:
          213|         __structuredAttrs = true;
          214|         exportReferencesGraph.graph = lib.concatMap (p: p.paths) allPaths;
             |         ^
          215|         inherit

       … in the condition of the assert statement
         at /nix/store/58hq018zklzi0jyjfks7g4q02bckvp7j-source/lib/customisation.nix:401:15:
          400|             outPath =
          401|               assert condition;
             |               ^
          402|               drv.${outputName}.outPath;

       … while evaluating the attribute 'handled'
         at /nix/store/58hq018zklzi0jyjfks7g4q02bckvp7j-source/pkgs/stdenv/generic/check-meta.nix:653:9:
          652|         # or, alternatively, just output a warning message.
          653|         handled = (
             |         ^
          654|           if valid == "yes" then

       … from call site
         at /nix/store/58hq018zklzi0jyjfks7g4q02bckvp7j-source/pkgs/stdenv/generic/check-meta.nix:657:14:
          656|           else if valid == "no" then
          657|             (handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; })
             |              ^
          658|           else if valid == "warn" then

       … while calling 'handleEvalIssue'
         at /nix/store/58hq018zklzi0jyjfks7g4q02bckvp7j-source/pkgs/stdenv/generic/check-meta.nix:301:5:
          300|     { meta, attrs }:
          301|     {
             |     ^
          302|       reason,

       … while calling the 'throw' builtin
         at /nix/store/58hq018zklzi0jyjfks7g4q02bckvp7j-source/pkgs/stdenv/generic/check-meta.nix:318:5:
          317|     in
          318|     handler msg;
             |     ^
          319|

       error: Package ‘mbedtls-2.28.10’ in /nix/store/58hq018zklzi0jyjfks7g4q02bckvp7j-source/pkgs/development/libraries/mbedtls/generic.nix:68 is marked as insecure, refusing to evaluate.


       Known issues:
        - Mbed TLS 2 is not maintained anymore. Please migrate to newer versions

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) for `nixos-rebuild` you can add ‘mbedtls-2.28.10’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "mbedtls-2.28.10"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘mbedtls-2.28.10’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "mbedtls-2.28.10"
              ];
            }
`
