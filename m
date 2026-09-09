From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird-relay: init module
Date: Wed, 09 Sep 2026 12:18:58 +0000
Message-ID: <559588.rc3968226138@nixpkgs.nixlore.dev>
In-Reply-To: <559588.rc3967514346@nixpkgs.nixlore.dev>
References: <559588@nixpkgs.nixlore.dev> <559588.rc3967514346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559588#discussion_r3968226138
X-GitHub-Login: woile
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

As far as I could tell, yes. I'm running it stateless in my configuration. 

To be honest, the TLS part is based on reading their documentation, I haven't tried it, and I wanted to, at least, leave this breadcrumbs in case someone wants to try it out. But it seems like a very advanced use case. I believe most people will run it behind their existing reverse proxy ( although I don't have any insights on this. )
