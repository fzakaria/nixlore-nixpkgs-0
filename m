From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taisei: on darwin now!
Date: Tue, 19 May 2026 13:06:16 +0000
Message-ID: <521761.rc3266496593@nixpkgs.nixlore.dev>
In-Reply-To: <521761.patch.ac6d3384c55f@nixpkgs.nixlore.dev>
References: <521761@nixpkgs.nixlore.dev> <521761.patch.ac6d3384c55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521761#discussion_r3266496593
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taisei/package.nix b/pkgs/by-name/ta/taisei/package.nix
> @@ -63,30 +69,41 @@ stdenv.mkDerivation (finalAttrs: {
>      zstd
>      opusfile
>      openssl
> -    spirv-cross
> +    hicolor-icon-theme
> +    libzip
>      mimalloc
> +    glslang

`glslang` is only needed for the `gles30` and `sdlgpu` backends AFAIK, both of which are non-functional on this build (and on the current nixpkgs build). If this is needed for macos and we can't manage to fix them on linux, then you should probably move it with `spirv-cross`.
