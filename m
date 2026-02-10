From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: fix musl build
Date: Tue, 10 Feb 2026 19:58:26 +0000
Message-ID: <484833.rc2789977377@nixpkgs.nixlore.dev>
In-Reply-To: <484833.patch.13a1c932a797@nixpkgs.nixlore.dev>
References: <484833@nixpkgs.nixlore.dev> <484833.patch.13a1c932a797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484833#discussion_r2789977377
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dpkg/package.nix b/pkgs/by-name/dp/dpkg/package.nix
> @@ -91,10 +91,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        stdenv.hostPlatform.libc == "glibc"
> +        || stdenv.hostPlatform.libc == "uclibc"
> +        || stdenv.hostPlatform.isFreeBSD
> +        || stdenv.hostPlatform.isOpenBSD
> +        || stdenv.hostPlatform.isNetBSD
> +      )
> +      ''
> +        # See <https://github.com/guillemj/dpkg/blob/$version/src/main/help.c#L93>

This link contains a not valid version: $version
