From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-oneapi.{base,hpc}: init at 2025.2.1.44
Date: Sun, 12 Oct 2025 03:40:08 +0000
Message-ID: <448561.rc2423315380@nixpkgs.nixlore.dev>
In-Reply-To: <448561.patch.6f80e9070507@nixpkgs.nixlore.dev>
References: <448561@nixpkgs.nixlore.dev> <448561.patch.6f80e9070507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448561#discussion_r2423315380
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-oneapi/base.nix b/pkgs/by-name/in/intel-oneapi/base.nix
> @@ -0,0 +1,254 @@
> [...]
> +      # fi_info, fi_pingpong: exits with 1 even if ran with `--help`
> +      # gdb-openapi: Python not initialized
> +      # hydra_bstrap_proxy, hydra_nameserver, hydra_pmi_proxy: doesn't respect --help
> +      # mpirun: can't find mpiexec.hydra for some reason
> +      # sycl-ls, sycl-trace: doesn't respect --help
> +      regex_skip="(.*-32)|(IMB-.*)|fi_info|fi_pingpong|gdb-oneapi|hydra_bstrap_proxy|hydra_nameserver|hydra_pmi_proxy|mpirun|sycl-ls|sycl-trace"
> +      export I_MPI_ROOT="${intel-oneapi}/mpi/latest"
> +      for bin in "${intel-oneapi}"/bin/*; do

> [!IMPORTANT]
> This is a blocking review comment.

`intel-oneapi` is an attribute set -- should this be `intel-oneapi.base`?
```console
$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure -L .#intel-oneapi.base.passthru.tests.all-binaries-run
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'intel-oneapi-test-all-binaries-run'
         whose name attribute is located at /nix/store/p3pcjsr1hmi63ry39h0k2xbb3h0h46k0-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'buildCommand' of derivation 'intel-oneapi-test-all-binaries-run'
         at /nix/store/p3pcjsr1hmi63ry39h0k2xbb3h0h46k0-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cannot coerce a set to a string: { base = { type = "derivation"; __ignoreNulls = true; __structuredAttrs = false; all = «thunk»; args = «thunk»; autoPatchelfIgnoreMissingDeps = «thunk»; buildInputs = «thunk»; builder = «thunk»; cmakeFlags = «thunk»; configureFlags = «thunk»; «43 attributes elided» }; «5 attributes elided» }
```
