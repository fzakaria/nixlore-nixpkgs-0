From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird-relay: init module
Date: Wed, 09 Sep 2026 13:36:29 +0000
Message-ID: <559588.rc3969055478@nixpkgs.nixlore.dev>
In-Reply-To: <559588.rc3967514346@nixpkgs.nixlore.dev>
References: <559588@nixpkgs.nixlore.dev> <559588.rc3967514346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559588#discussion_r3969055478
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/netbird-relay.md b/nixos/modules/services/networking/netbird/netbird-relay.md
> @@ -0,0 +1,114 @@
> [...]
> +      stun-ports = [ 3479 ];
> +      letsencrypt-domains = [ relayDomain ];
> +      letsencrypt-data-dir = "/var/lib/netbird-relay";
> +    };
> +    openFirewall = true;
> +    authSecretFile = "/run/auth_secret";
> +  };
> +  systemd.services.netbird-relay.serviceConfig.StateDirectory = "netbird-relay";

Maybe at least add an assertion that when people set a letsencrypt-domain the stateDirectory must be set as well. I want to prevent people from having to debug this just because they didn't read the docs till the end.
I also always run these things behind a reverse proxy but maybe if you have multiple relays, you don't need a proxy for each of them and it's easier to let it handle everything itself.
