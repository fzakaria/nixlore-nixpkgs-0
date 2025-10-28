From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] aliases: clean up
Date: Tue, 28 Oct 2025 11:50:07 +0000
Message-ID: <456065.rc2469260148@nixpkgs.nixlore.dev>
In-Reply-To: <456065.patch.fbf01f54b175@nixpkgs.nixlore.dev>
References: <456065@nixpkgs.nixlore.dev> <456065.patch.fbf01f54b175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456065#discussion_r2469260148
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -390,366 +259,197 @@ mapAliases {
> [...]
> -  alass = throw "'alass' has been removed due to being unmaintained upstream"; # Added 2025-01-25
> -  alsaLib = throw "'alsaLib' has been renamed to/replaced by 'alsa-lib'"; # Converted to throw 2024-10-17
> -  alsaOss = throw "'alsaOss' has been renamed to/replaced by 'alsa-oss'"; # Converted to throw 2024-10-17
> -  alsaPlugins = throw "'alsaPlugins' has been renamed to/replaced by 'alsa-plugins'"; # Converted to throw 2024-10-17
> -  alsaPluginWrapper = throw "'alsaPluginWrapper' has been renamed to/replaced by 'alsa-plugins-wrapper'"; # Converted to throw 2024-10-17
> -  alsaTools = throw "'alsaTools' has been renamed to/replaced by 'alsa-tools'"; # Converted to throw 2024-10-17
> -  alsaUtils = throw "'alsaUtils' has been renamed to/replaced by 'alsa-utils'"; # Converted to throw 2024-10-17
> +  akkoma-emoji = throw "'akkoma-emoji' has been renamed to/replaced by 'blobs_gg'"; # Converted to throw 2025-10-27

`recurseIntoAttrs` was not treated correctly it seems.
The original attr path was `akkoma-emoji.blobs_gg`, now `akkoma-emoji` itself throws. This is probably fine because `akkoma-emoji` also does not exist anymore, but technically this is a broader throw than before.
