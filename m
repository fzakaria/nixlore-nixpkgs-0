From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird-relay: init module
Date: Sun, 13 Sep 2026 09:08:16 +0000
Message-ID: <559588.rc3999262100@nixpkgs.nixlore.dev>
In-Reply-To: <559588.rc3967514346@nixpkgs.nixlore.dev>
References: <559588@nixpkgs.nixlore.dev> <559588.rc3967514346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559588#discussion_r3999262100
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

Well, I decided to automatically set, it took a  bit more, but now `StateDirectory` is set if you use let's encrypt
