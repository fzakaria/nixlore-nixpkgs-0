From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: add dbus config for avahi
Date: Mon, 17 Aug 2026 11:03:51 +0000
Message-ID: <548066.rc3795794028@nixpkgs.nixlore.dev>
In-Reply-To: <548066.patch.47a7c1608eba@nixpkgs.nixlore.dev>
References: <548066@nixpkgs.nixlore.dev> <548066.patch.47a7c1608eba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548066#discussion_r3795794028
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
> @@ -255,6 +258,32 @@ in
> [...]
> +
> +    services.avahi = {
> +      enable = true;
> +      publish = {
> +        enable = true;
> +        userServices = true;
> +      };
> +    };

I don't think we should automatically add this and the `wants` above. `snapserver` works just fine without it, and in my own installations I don't need autodiscovery for it.
