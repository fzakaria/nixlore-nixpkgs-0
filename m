From: "Soveu" <Soveu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: fix allowBitmaps option with recent fontconfig versions
Date: Thu, 09 Oct 2025 16:59:34 +0000
Message-ID: <449715.rc2417397994@nixpkgs.nixlore.dev>
In-Reply-To: <449715.patch.e54d5525054d@nixpkgs.nixlore.dev>
References: <449715@nixpkgs.nixlore.dev> <449715.patch.e54d5525054d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449715#discussion_r2417397994
X-GitHub-Login: Soveu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
> @@ -219,6 +219,10 @@ let
>            replaceDefaultConfig "11-lcdfilter-default.conf" "11-lcdfilter-${cfg.subpixel.lcdfilter}.conf"
>          )}
>  
> +        ${lib.optionalString cfg.allowBitmaps ''

Seems like line 137 should be tweaked instead?
