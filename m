From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {bash-completion,util-linux}: fix `mount -t` tab completion
Date: Tue, 19 Aug 2025 06:29:31 +0000
Message-ID: <434773.rc2284237312@nixpkgs.nixlore.dev>
In-Reply-To: <434773.patch.0e113241968c@nixpkgs.nixlore.dev>
References: <434773@nixpkgs.nixlore.dev> <434773.patch.0e113241968c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434773#discussion_r2284237312
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
> @@ -82,11 +82,15 @@ stdenv.mkDerivation (finalPackage: rec {
> [...]
>  
>      substituteInPlace sys-utils/eject.c \
> -      --replace "/bin/umount" "$bin/bin/umount"
> +      --replace-fail "/bin/umount" "$bin/bin/umount"
> +
> +    # fix `mount -t` tab completion
> +    substituteInPlace bash-completion/{blkid,mount,umount} \
> +      --replace-fail "/lib/modules" "/run/current-system/kernel-modules/lib/modules"

Same here
