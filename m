From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: add some missing dynamic dependencies (dlopen)
Date: Thu, 06 Aug 2026 22:06:21 +0000
Message-ID: <549346.rc3732128326@nixpkgs.nixlore.dev>
In-Reply-To: <549346.patch.67e5bee8a6a4@nixpkgs.nixlore.dev>
References: <549346@nixpkgs.nixlore.dev> <549346.patch.67e5bee8a6a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549346#discussion_r3732128326
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/libnvshmem.nix b/pkgs/development/cuda-modules/packages/libnvshmem.nix
> @@ -186,6 +196,54 @@ backendStdenv.mkDerivation (finalAttrs: {
> [...]
> +      for d in "$@"; do [[ ":$rp:" == *":$d:"* ]] || rp=''${rp:+$rp:}$d; done
> +      patchelf --set-rpath "$rp" "$elf"
> +    }
> +
> +    nixLog "adding dlopen'd transport libraries to the transport plugins' runpath"
> +    for transport in "$out"/lib/nvshmem_transport_*.so.*.*; do
> +      addMissing "$transport" ${
> +        concatMapStringsSep " " (p: ''"${getLib p}/lib"'') ([ rdma-core ] ++ optional withGdrcopy gdrcopy)

I think you could (should?) replace all such instances to `lib.makeLibraryPath`. I can do it for you if you're OK.
