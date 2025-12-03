From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-spreed-signaling: init module
Date: Wed, 03 Dec 2025 16:39:38 +0000
Message-ID: <458884.rc2585856963@nixpkgs.nixlore.dev>
In-Reply-To: <458884.rc2565800298@nixpkgs.nixlore.dev>
References: <458884@nixpkgs.nixlore.dev> <458884.rc2565800298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458884#discussion_r2585856963
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nextcloud-spreed-signaling.md b/nixos/modules/services/networking/nextcloud-spreed-signaling.md
> @@ -0,0 +1,71 @@
> [...]
> +  };
> +}
> +```
> +
> +## NATS {#module-services-nextcloud-spreed-signaling-nats}
> +
> +By default, `services.nextcloud-spreed-signaling` uses an internal / loopback NATS implementation.
> +To connect to an actual NATS backend (e.g. one enabled via `services.nats`), set [`services.nextcloud-spreed-signaling.settings.nats.url`](#opt-services.nextcloud-spreed-signaling.settings.nats.url) accordingly.

It should work like this

```nix
services.netxcloud-spreed-signaling.settings.nats.url = [ "nats://${config.services.nats.settings.host}:${builtins.toString config.services.nats.port}" ];

services.nats = {
  enable = true;
  settings = {
    host = "127.0.0.1";
  };
};
```

EDIT: Tested an it works `natsclient.go:108: Connection established to nats://127.0.0.1:4222`
I wonder if there are disadvantages to using the internal nats? Maybe something to do with security?
