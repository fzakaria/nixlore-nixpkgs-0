From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sun, 18 Jan 2026 15:48:32 +0000
Message-ID: <481112.rc2702519473@nixpkgs.nixlore.dev>
In-Reply-To: <481112.rc2702480919@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.rc2702480919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r2702519473
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
> @@ -702,6 +222,11 @@ stdenv.mkDerivation rec {
>    ++ lib.optionals xenPvhSupport [
>      "--with-platform=xen_pvh"
>      "--target=${xenPvhSystemsBuild.${stdenv.hostPlatform.system}.target}"
> +  ]
> +  ++ lib.optionals corebootSupport [
> +    "--with-platform=coreboot"
> +    "--enable-boot-time"
> +    "--disable-werror"

Describe why they're "a must" in a comment, and report the warning(s) to upstream (if they're not reported already).
