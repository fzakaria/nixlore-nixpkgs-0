From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nccl4py: add support for `cudaPackages.nccl-ep`
Date: Sun, 09 Aug 2026 10:18:30 +0000
Message-ID: <550732.rc3743435805@nixpkgs.nixlore.dev>
In-Reply-To: <550732.patch.ded227d63bf9@nixpkgs.nixlore.dev>
References: <550732@nixpkgs.nixlore.dev> <550732.patch.ded227d63bf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550732#discussion_r3743435805
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nccl4py/default.nix b/pkgs/development/python-modules/nccl4py/default.nix
> @@ -50,16 +54,36 @@ buildPythonPackage (finalAttrs: {
> [...]
> +        --replace-fail \
> +          'load_nvidia_dynamic_lib("nccl")' \
> +          'dlopen("${lib.getLib cudaPackages.nccl}/lib/libnccl.so.2", RTLD_NOW | RTLD_GLOBAL)'
> +
> +      substituteInPlace nccl/bindings/_internal/nccl_ep_linux.pyx \
> +        --replace-fail \
> +          'cdef bytes path_bytes = _resolve_library_path().encode()' \
> +          'cdef bytes path_bytes = b"${cudaPackages.nccl-ep}/lib/libnccl_ep.so"'

```suggestion
          'cdef bytes path_bytes = b"${lib.getLib cudaPackages.nccl-ep}/lib/libnccl_ep.so"'
```
