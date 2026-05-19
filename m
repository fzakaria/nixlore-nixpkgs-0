From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taisei: on darwin now!
Date: Tue, 19 May 2026 15:15:43 +0000
Message-ID: <521761.rc3267433552@nixpkgs.nixlore.dev>
In-Reply-To: <521761.rc3266496593@nixpkgs.nixlore.dev>
References: <521761@nixpkgs.nixlore.dev> <521761.rc3266496593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521761#discussion_r3267433552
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

I meant moving it inside the lib.optionals like so (I should have been clearer, sorry):

`lib.optionals stdenv.hostPlatform.isDarwin [ glslang spirv-cross ]`

As to not needlessly bundle `glslang` with the `x86_64-linux` build if we don't end up using it.
