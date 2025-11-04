From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] etterna: fix build on aarch64-linux
Date: Tue, 04 Nov 2025 18:18:10 +0000
Message-ID: <458263.rc2491629842@nixpkgs.nixlore.dev>
In-Reply-To: <458263.patch.e3df16395a06@nixpkgs.nixlore.dev>
References: <458263@nixpkgs.nixlore.dev> <458263.patch.e3df16395a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458263#discussion_r2491629842
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -207,7 +207,7 @@ stdenv'.mkDerivation (finalAttrs: {
>    ++ lib.optional stdenv.cc.isClang "-DPYTHON_LINKFLAGS=" # Clang doesn't support "-export-dynamic"
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [
>      "-DLIBDIR=/does-not-exist"
> -    "-DSSE2NEON_INCLUDE_DIR=${sse2neon}/lib"
> +    "-DSSE2NEON_INCLUDE_DIR=${sse2neon}/include"

I assume this is fine. Blender is currently marked broken on Darwin, anyway.
