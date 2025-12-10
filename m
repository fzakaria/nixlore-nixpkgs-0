From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse{,3}: fix build for FreeBSD
Date: Wed, 10 Dec 2025 17:00:37 +0000
Message-ID: <469637.rc2607482580@nixpkgs.nixlore.dev>
In-Reply-To: <469637.rc2607386865@nixpkgs.nixlore.dev>
References: <469637@nixpkgs.nixlore.dev> <469637.rc2607386865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469637#discussion_r2607482580
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
> @@ -114,7 +125,7 @@ stdenv.mkDerivation rec {
>  
>    # Drop `/etc/fuse.conf` because it is a no-op config and
>    # would conflict with our fuse module.
> -  postInstall = lib.optionalString isFuse3 ''
> +  postInstall = lib.optionalString (isFuse3 && stdenv.hostPlatform.isLinux) ''

I'm not sure I understand this comment. Are you suggesting that platforms which can't build fuse3 should instead build fuse2?
