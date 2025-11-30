From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-spreed-signaling: init module
Date: Sun, 30 Nov 2025 11:01:48 +0000
Message-ID: <458884.rc2573585262@nixpkgs.nixlore.dev>
In-Reply-To: <458884.rc2565810272@nixpkgs.nixlore.dev>
References: <458884@nixpkgs.nixlore.dev> <458884.rc2565810272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458884#discussion_r2573585262
X-GitHub-Login: Naxdy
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

I think the idea of using https on the spreed server directly is more for (local) testing, with self-signed certs, given that upstream recommends using a web server like Apache or nginx to act as a frontend anyway.

I did add a `configureNginx` option like you suggested, along with an example in the docs on how to provision certificates using nginx's `enableACME` option.
