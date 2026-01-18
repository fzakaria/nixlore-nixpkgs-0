From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sun, 18 Jan 2026 16:14:13 +0000
Message-ID: <481112.rc2702537169@nixpkgs.nixlore.dev>
In-Reply-To: <481112.rc2702480919@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.rc2702480919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r2702537169
X-GitHub-Login: hustlerone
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

I copypasted what Coreboot did.

Reviewing the flags again, you are correct about `--disable-werror`.
It might be preferrable for `--enable-boot-time` to stay since they are helpful when diagnosing loading issues.

I've pushed the changes now.
