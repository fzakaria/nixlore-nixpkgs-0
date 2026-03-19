From: "gregorburger" <gregorburger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libwebp: fix mingw build
Date: Thu, 19 Mar 2026 09:52:10 +0000
Message-ID: <500981.rc2958939320@nixpkgs.nixlore.dev>
In-Reply-To: <500981.rc2954746550@nixpkgs.nixlore.dev>
References: <500981@nixpkgs.nixlore.dev> <500981.rc2954746550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500981#discussion_r2958939320
X-GitHub-Login: gregorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libwebp/package.nix b/pkgs/by-name/li/libwebp/package.nix
> @@ -65,6 +65,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      (lib.cmakeBool "WEBP_BUILD_LIBWEBPMUX" libwebpmuxSupport)
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isMinGW [
> +    (lib.cmakeBool "WEBP_BUILD_CWEBP" false)
> +    (lib.cmakeBool "WEBP_BUILD_DWEBP" false)
> +    (lib.cmakeBool "WEBP_BUILD_GIF2WEBP" false)
> +    (lib.cmakeBool "WEBP_BUILD_IMG2WEBP" false)
> +    (lib.cmakeBool "WEBP_BUILD_VWEBP" false)

@SuperSandro2000 I tried to integrate it into the above the conditionals, they are quite long now. I could redefine `stdenv.hostPlatform.isMinGW` to have a shorter name if you like?
