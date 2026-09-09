From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird-relay: init module
Date: Wed, 09 Sep 2026 13:30:08 +0000
Message-ID: <559588.rc3968995401@nixpkgs.nixlore.dev>
In-Reply-To: <559588.rc3967356874@nixpkgs.nixlore.dev>
References: <559588@nixpkgs.nixlore.dev> <559588.rc3967356874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559588#discussion_r3968995401
X-GitHub-Login: PatrickDaG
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

I like approaches like this: https://github.com/NixOS/nixpkgs/blob/d794da772e31f1299fa080e36bb33e1da29c2fe4/nixos/modules/services/web-apps/firefly-iii-data-importer.nix#L20 That allow you to add arbitrary settings from files, and are completely extensible.

But this is more brittle than your approach, I do see the point in forcing users to set the required values instead of failing at runtime. I'm ok with your approach as well.
