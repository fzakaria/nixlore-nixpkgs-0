From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libwebp: fix mingw build
Date: Wed, 18 Mar 2026 16:33:44 +0000
Message-ID: <500981.rc2954746550@nixpkgs.nixlore.dev>
In-Reply-To: <500981.patch.b23840cb1dde@nixpkgs.nixlore.dev>
References: <500981@nixpkgs.nixlore.dev> <500981.patch.b23840cb1dde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500981#discussion_r2954746550
X-GitHub-Login: SuperSandro2000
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

We define this flag now twice. Should we integrate it into the above us?
