From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird-relay: init module
Date: Wed, 09 Sep 2026 12:10:14 +0000
Message-ID: <559588.rc3968153404@nixpkgs.nixlore.dev>
In-Reply-To: <559588.rc3967356874@nixpkgs.nixlore.dev>
References: <559588@nixpkgs.nixlore.dev> <559588.rc3967356874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559588#discussion_r3968153404
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/netbird-relay.nix b/nixos/modules/services/networking/netbird/netbird-relay.nix
> @@ -0,0 +1,237 @@
> [...]
> +
> +        WARNING: You must manually open listen-address port/tcp and port 80/tcp,
> +        if you are exposing the relay directly to the internet.
> +        Review [set-up-external-relays](https://docs.netbird.io/selfhosted/maintenance/scaling/set-up-external-relays)
> +      '';
> +    };
> +
> +    authSecretFile = lib.mkOption {

I've seen modules with environmentFile and with the secrets bubbling up to the configuration. 

To me, it feels right to expose exactly which secret you need to configure to have the module up and running, is less guesswork and more welcoming.

But it doesn't matter to me, as I know how to configure it. I can change it if you prefer so 👍
