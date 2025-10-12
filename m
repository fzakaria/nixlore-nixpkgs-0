From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-oneapi.{base,hpc}: init at 2025.2.1.44
Date: Sun, 12 Oct 2025 03:38:53 +0000
Message-ID: <448561.rc2423314742@nixpkgs.nixlore.dev>
In-Reply-To: <448561.patch.6f80e9070507@nixpkgs.nixlore.dev>
References: <448561@nixpkgs.nixlore.dev> <448561.patch.6f80e9070507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448561#discussion_r2423314742
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-oneapi/base.nix b/pkgs/by-name/in/intel-oneapi/base.nix
> @@ -0,0 +1,254 @@
> [...]
> +      unpackPhase = ''
> +        cp ${./test.c} test.c
> +      '';
> +
> +      nativeBuildInputs = [
> +        pkg-config
> +      ];
> +      buildInputs = [ intel-oneapi ];

> [!IMPORTANT]
> This is a blocking review comment.

`intel-oneapi` is an attribute set -- should this be `intel-oneapi.base`?
```console
$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure -L .#intel-oneapi.base.passthru.tests.mkl-libs
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'intel-oneapi-test-mkl-libs'
         whose name attribute is located at /nix/store/wls79hsg20lkdpjdygjk2k8rfxg1zwrf-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'buildInputs' of derivation 'intel-oneapi-test-mkl-libs'
         at /nix/store/wls79hsg20lkdpjdygjk2k8rfxg1zwrf-source/pkgs/stdenv/generic/make-derivation.nix:596:13:
          595|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          596|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          597|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Dependency is not of a valid type: element 1 of buildInputs for intel-oneapi-test-mkl-libs
```
