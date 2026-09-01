From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zerobyte: init at 0.42.0 and add module
Date: Tue, 01 Sep 2026 12:58:43 +0000
Message-ID: <557765.rc3904309080@nixpkgs.nixlore.dev>
In-Reply-To: <557765.patch.70d2c16dcc3b@nixpkgs.nixlore.dev>
References: <557765@nixpkgs.nixlore.dev> <557765.patch.70d2c16dcc3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557765#discussion_r3904309080
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/zerobyte.nix b/nixos/modules/services/web-apps/zerobyte.nix
> @@ -0,0 +1,262 @@
> [...]
> +        ENABLE_LOCAL_AGENT = lib.boolToString cfg.enableLocalAgent;
> +      }
> +      // lib.optionalAttrs (cfg.provisioningFile != null) {
> +        PROVISIONING_PATH = "%d/provisioning.json";
> +      }
> +      // lib.optionalAttrs (cfg.appSecretFile != null) {
> +        APP_SECRET_FILE = "%d/app-secret";
> +      }

And I'm pretty sure these too don't comply with RFC 42...
