From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove obsolete x86_64-darwin code
Date: Mon, 26 Oct 2026 13:36:09 +0000
Message-ID: <572291.rc4377805856@nixpkgs.nixlore.dev>
In-Reply-To: <572291.patch.ad4ea73728dc@nixpkgs.nixlore.dev>
References: <572291@nixpkgs.nixlore.dev> <572291.patch.ad4ea73728dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572291#discussion_r4377805856
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xh/xhyve/package.nix b/pkgs/by-name/xh/xhyve/package.nix
> @@ -43,6 +43,6 @@ stdenv.mkDerivation rec {
>      license = lib.licenses.bsd2;
>      platforms = lib.platforms.darwin;
>      # never built on aarch64-darwin since first introduction in nixpkgs
> -    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
> +    broken = stdenv.hostPlatform.isDarwin;

xhyve doesn’t support aarch64-darwin and appears to be unmaintained upstream. This package should probably just be dropped.
