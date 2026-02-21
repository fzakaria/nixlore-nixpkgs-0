From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: add invisible-mirror mirror
Date: Sat, 21 Feb 2026 13:07:02 +0000
Message-ID: <489559.rc2836169371@nixpkgs.nixlore.dev>
In-Reply-To: <489559.patch.99fcdf2b9f35@nixpkgs.nixlore.dev>
References: <489559@nixpkgs.nixlore.dev> <489559.patch.99fcdf2b9f35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489559#discussion_r2836169371
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -22,7 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
>    pname = "ncurses" + lib.optionalString (abiVersion == "5") "-abi5-compat";
>  
>    src = fetchurl {
> -    url = "https://invisible-island.net/archives/ncurses/ncurses-${finalAttrs.version}.tar.gz";
> +    urls = [
> +      "https://invisible-island.net/archives/ncurses/ncurses-${finalAttrs.version}.tar.gz"
> +      # invisible-island.net may be firewall blocked on some networks
> +      "https://ftp.gnu.org/gnu/ncurses/ncurses-${finalAttrs.version}.tar.gz"

Seems there's already a precedent - relying on `invisible-mirror.net`:

- https://github.com/NixOS/nixpkgs/blob/0ccffdeb46f0ba5124ea6641b921222fd5b9904a/pkgs/by-name/ly/lynx/package.nix#L21
- https://github.com/NixOS/nixpkgs/blob/0ccffdeb46f0ba5124ea6641b921222fd5b9904a/pkgs/by-name/ma/mawk/package.nix#L16
-  https://github.com/NixOS/nixpkgs/blob/0ccffdeb46f0ba5124ea6641b921222fd5b9904a/pkgs/by-name/di/diffstat/package.nix#L16

I'd say we should use the same pattern here.
