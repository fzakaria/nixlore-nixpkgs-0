From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird-relay: init module
Date: Wed, 09 Sep 2026 10:42:01 +0000
Message-ID: <559588.rc3967438339@nixpkgs.nixlore.dev>
In-Reply-To: <559588.patch.c3472d08f978@nixpkgs.nixlore.dev>
References: <559588@nixpkgs.nixlore.dev> <559588.patch.c3472d08f978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559588#discussion_r3967438339
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/netbird-relay.nix b/nixos/modules/services/networking/netbird/netbird-relay.nix
> @@ -0,0 +1,237 @@
> [...]
> +        message = "services.netbird.relay requires NB_AUTH_SECRET, either set authSecretFile or configure it in environmentFile";
> +      }
> +      {
> +        assertion = !(cfg.settings.auth-secret or null != null);
> +        message = "settings.auth-secret puts the secret into the nix store and the cli args. Use relay.authSecretFile instead";
> +      }
> +      {
> +        assertion = (cfg.settings ? "exposed-address");

Can you remove the default = {} value for the settings, in which case this should not be needed?
