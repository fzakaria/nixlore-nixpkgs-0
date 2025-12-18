From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: 258.3 -> 259
Date: Thu, 18 Dec 2025 12:52:46 +0000
Message-ID: <472008.rc2630956143@nixpkgs.nixlore.dev>
In-Reply-To: <472008.patch.49213e95621c@nixpkgs.nixlore.dev>
References: <472008@nixpkgs.nixlore.dev> <472008.patch.49213e95621c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472008#discussion_r2630956143
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -481,6 +481,10 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.mesonOption "mount-path" "${lib.getOutput "mount" util-linux}/bin/mount")
>      (lib.mesonOption "umount-path" "${lib.getOutput "mount" util-linux}/bin/umount")
>  
> +    # Swap
> +    (lib.mesonOption "swapon-path" "${lib.getOutput "swap" util-linux}/sbin/swapon")

an `agetty-path` was also added.  We're not setting it as we override the entire `agetty.service` in NixOS module but maybe we should so that the one shipped with systemd actually works on NixOS
