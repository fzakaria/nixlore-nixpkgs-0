From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: config extend
Date: Thu, 31 Jul 2025 20:11:10 +0000
Message-ID: <428153.rc2246285902@nixpkgs.nixlore.dev>
In-Reply-To: <428153.rc2240685460@nixpkgs.nixlore.dev>
References: <428153@nixpkgs.nixlore.dev> <428153.rc2240685460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428153#discussion_r2246285902
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -347,20 +387,28 @@ in
> [...]
>  
> -                if [ ! -f "$settings" ]; then
> +                if [ ! -f "$settings_file" ]; then
>                    echo "Preparing settings.php for ${hostName}..."
> -                  cp "$defaultSettings" "$settings_file"
> +                  cp $defaultSettings $settings_file
> +                  printf "\n\n// NixOS settings file import."
> +                  printf "require dirname(__FILE__) . '/settings.nixos-${hostName}.php';\n" >> $settings_file

OK, new angle. I'm using writeText to just write the PHP text I need and then `cp` it in the unit file. This allows me to avoid using the here-document syntax. For whatever reason, here-document doesn't play nice with systemd services, but it works fine in mkDerivation and in other places.

When I looked at the derivation file that the service spits out, it's all formatted on one line, so that might explain things. Either way, this is a little more nixified.

Please let me know what you think, and thanks for helping me work through this.
