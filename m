From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: add some missing dynamic dependencies (dlopen)
Date: Thu, 06 Aug 2026 22:05:31 +0000
Message-ID: <549346.rc3732125330@nixpkgs.nixlore.dev>
In-Reply-To: <549346.patch.67e5bee8a6a4@nixpkgs.nixlore.dev>
References: <549346@nixpkgs.nixlore.dev> <549346.patch.67e5bee8a6a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549346#discussion_r3732125330
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/libnvshmem.nix b/pkgs/development/cuda-modules/packages/libnvshmem.nix
> @@ -186,6 +196,54 @@ backendStdenv.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
> +  # These are all dlopen'd by bare soname, so buildInputs alone never reaches a RUNPATH. The contrast
> +  # is visible within this package: ibgda links libmlx5.so.1 and so does pick up rdma-core, while
> +  # ibrc -- the default transport -- only dlopens libibverbs.so.1 and would get nothing.
> +  postFixup = ''
> +    # Skips entries already present, so ibgda does not end up with rdma-core twice.
> +    addMissing() {

```suggestion
  postFixup =
    # Skips entries already present, so ibgda does not end up with rdma-core twice.
    ''
```
Nit: try to keep comments outside of nix strings.
