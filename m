From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zerobyte: init at 0.42.0 and add module
Date: Wed, 02 Sep 2026 07:59:30 +0000
Message-ID: <557765.rc3911978284@nixpkgs.nixlore.dev>
In-Reply-To: <557765.patch.70d2c16dcc3b@nixpkgs.nixlore.dev>
References: <557765@nixpkgs.nixlore.dev> <557765.patch.70d2c16dcc3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557765#discussion_r3911978284
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/zerobyte.nix b/nixos/modules/services/web-apps/zerobyte.nix
> @@ -0,0 +1,232 @@
> [...]
> +        message = "services.zerobyte.settings.BASE_URL must be set.";
> +      }
> +      {
> +        assertion = cfg.appSecretFile != null || cfg.environmentFile != null;
> +        message = ''
> +          services.zerobyte: A secret is required to encrypt sensitive data in
> +          the database. Set `services.zerobyte.appSecretFile` or provide
> +          `APP_SECRET` via `services.zerobyte.environmentFile`.

Maybe assert also that `APP_SECRET` is not set in `services.zerobyte.settings`?
