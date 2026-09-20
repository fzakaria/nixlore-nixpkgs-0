From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: respect mkDefault and fix defaultText
Date: Sun, 20 Sep 2026 13:26:30 +0000
Message-ID: <564052.rc4057045304@nixpkgs.nixlore.dev>
In-Reply-To: <564052.patch.b1fb1aa9a259@nixpkgs.nixlore.dev>
References: <564052@nixpkgs.nixlore.dev> <564052.patch.b1fb1aa9a259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564052#discussion_r4057045304
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -281,7 +281,8 @@ in
>        };
>  
>        backdrop = lib.mkOption {
> -        default = null;
> +        default = if (cfg.style.wallpapers == [ defaultWallpaper ]) then "2F302F" else null;
> +        defaultText = lib.literalExpression "null";

This is inaccurate.
