From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: use a merged /usr layout
Date: Wed, 11 Nov 2026 17:02:02 +0000
Message-ID: <582670.rc4540841528@nixpkgs.nixlore.dev>
In-Reply-To: <582670.patch.3f1259cfc05f@nixpkgs.nixlore.dev>
References: <582670@nixpkgs.nixlore.dev> <582670.patch.3f1259cfc05f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582670#discussion_r4540841528
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -170,6 +170,14 @@ let
> [...]
>      inherit (config.boot.initrd) compressor compressorArgs prepend;
>  
> +    # Merged /usr layout, otherwise systemd taints the initrd with
> +    # unmerged-usr and unmerged-bin.
> +    symlinks = {
> +      "/bin" = "usr/bin";
> +      "/sbin" = "usr/sbin";
> +      "/usr/sbin" = "bin";

Why not point all of them at /usr/bin? That seems the cleanest to me.
