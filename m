From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-spreed-signaling: init module
Date: Sun, 30 Nov 2025 20:39:33 +0000
Message-ID: <458884.rc2574799199@nixpkgs.nixlore.dev>
In-Reply-To: <458884.patch.fd676936a36e@nixpkgs.nixlore.dev>
References: <458884@nixpkgs.nixlore.dev> <458884.patch.fd676936a36e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458884#discussion_r2574799199
X-GitHub-Login: Artturin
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

I wonder what internal services this refers to? ~~and does this have to be set when using an external NATS.~~ Has to be set always at least according to the module `The option 'services.nextcloud-spreed-signaling.settings.clients.internalsecretFile' was accessed but has no value defined. Try setting the option.`
What is the format of the file? Is it a [dotenv file](https://www.dotenv.org/docs/security/env.html)?
