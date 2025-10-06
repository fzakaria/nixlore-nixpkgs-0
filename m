From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add secretSettings option
Date: Mon, 06 Oct 2025 22:08:26 +0000
Message-ID: <448238.rc2408817554@nixpkgs.nixlore.dev>
In-Reply-To: <448238.rc2407875585@nixpkgs.nixlore.dev>
References: <448238@nixpkgs.nixlore.dev> <448238.rc2407875585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448238#discussion_r2408817554
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -352,8 +377,8 @@ in
>          IMMICH_MEDIA_LOCATION = cfg.mediaLocation;
>          IMMICH_MACHINE_LEARNING_URL = "http://localhost:3003";
>        }
> -      // lib.optionalAttrs (cfg.settings != null) {
> -        IMMICH_CONFIG_FILE = "${format.generate "immich.json" cfg.settings}";
> +      // lib.optionalAttrs (cfg.settings != null || cfg.settingsFile != null) {

I'm very sorry about that. Fixed in https://github.com/NixOS/nixpkgs/pull/449271.
