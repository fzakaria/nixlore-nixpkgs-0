From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-spreed-signaling: init module
Date: Wed, 26 Nov 2025 17:06:15 +0000
Message-ID: <458884.rc2565810272@nixpkgs.nixlore.dev>
In-Reply-To: <458884.patch.fd676936a36e@nixpkgs.nixlore.dev>
References: <458884@nixpkgs.nixlore.dev> <458884.patch.fd676936a36e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458884#discussion_r2565810272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nextcloud-spreed-signaling.nix b/nixos/modules/services/networking/nextcloud-spreed-signaling.nix
> @@ -0,0 +1,515 @@
> [...]
> +        assertion =
> +          (cfg.settings.https.listen != null)
> +          -> ((cfg.settings.https.certificate != null) && (cfg.settings.https.key != null));
> +        message = ''
> +          When enabling `services.nextcloud-spreed-signaling.settings.https.listen`, you must specify certificate &
> +          private key files.
> +        '';
> +      }

Can we integrate this easily with enableACME of nginx?
