From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute2: fix musl
Date: Mon, 26 Jan 2026 17:23:16 +0000
Message-ID: <484076.rc2728532439@nixpkgs.nixlore.dev>
In-Reply-To: <484076.patch.09f239b2d0b8@nixpkgs.nixlore.dev>
References: <484076@nixpkgs.nixlore.dev> <484076.patch.09f239b2d0b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484076#discussion_r2728532439
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iproute2/package.nix b/pkgs/by-name/ip/iproute2/package.nix
> @@ -25,6 +26,13 @@ stdenv.mkDerivation rec {
>      hash = "sha256-a6Ug4ZdeTFDckx7q6R6jfBmLihc3RIhfiJW4QyX51FY=";
>    };
>  
> +  patches = lib.optionals stdenv.hostPlatform.isMusl [
> +    (fetchpatch {
> +      url = "https://hina.lysator.liu.se/pub/gentoo-portage/sys-apps/iproute2/files/iproute2-6.18.0-musl.patch";

Let's take the canonical version from upstream: https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=6c1113633fde

And it should be unconditional so it doesn't get missed for cleanup on upgrade.  If you need this urgently we can do it conditionally on master if you promise to make it unconditional on staging after merge.
