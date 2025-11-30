From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-spreed-signaling: init module
Date: Sun, 30 Nov 2025 21:53:52 +0000
Message-ID: <458884.rc2574956389@nixpkgs.nixlore.dev>
In-Reply-To: <458884.rc2574799199@nixpkgs.nixlore.dev>
References: <458884@nixpkgs.nixlore.dev> <458884.rc2574799199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458884#discussion_r2574956389
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nextcloud-spreed-signaling.nix b/nixos/modules/services/networking/nextcloud-spreed-signaling.nix
> @@ -0,0 +1,569 @@
> [...]
> +            clients = mkSecretOptions {
> +              name = "internalsecret";
> +              path = "clients";
> +              description = ''
> +                Shared secret for connections from internal clients.
> +                This must be the same value as configured in the respective internal services.
> +              '';
> +            };

It's just a file with text in it, which then becomes the value of this option, similar to other "secret file" type of options, e.g. `services.gitea.mailerPasswordFile`. For local testing, you could use `pkgs.writeText` for this.

The secret needs to be the same as in the Nextcloud instance(s), as configured at the Talk settings page:

https://github.com/user-attachments/assets/84b61b3c-ec69-4d9d-bd48-f57c936fdce9
