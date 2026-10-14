From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Wed, 14 Oct 2026 16:16:43 +0000
Message-ID: <573885.rc4273352030@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.34eede40e5ca@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.34eede40e5ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4273352030
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -165,8 +165,15 @@ stdenv'.mkDerivation (finalAttrs: {
> [...]
>    + (lib.optionalString rocmSupport ''
> -    substituteInPlace extern/hipew/src/hipew.c --replace-fail '"/opt/rocm/hip/lib/libamdhip64.so.${lib.versions.major rocmPackages.clr.version}"' '"${rocmPackages.clr}/lib/libamdhip64.so"'
> -    substituteInPlace extern/hipew/src/hipew.c --replace-fail '"opt/rocm/hip/bin"' '"${rocmPackages.clr}/bin"'
> +    # hipew.c dlopens HIP by trying a list of candidate sonames; rewrite the
> +    # bare "libamdhip64.so" one to clr's absolute store path. (The old line
> +    # keyed "/opt/rocm/hip/lib/libamdhip64.so.N" off clr.version's major,
> +    # which broke at ROCm 10: the HIP soname major stayed 7 — hip's VERSION
> +    # reads 7.15.0 — while clr.version became 10.x, so ".so.10" matched

https://github.com/blender/blender/blob/main/extern/hipew/src/hipew.c#L244-L251
