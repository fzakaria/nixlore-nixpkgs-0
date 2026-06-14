From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Sun, 14 Jun 2026 14:23:06 +0000
Message-ID: <523179.rc3409680811@nixpkgs.nixlore.dev>
In-Reply-To: <523179.r4493042837@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev> <523179.r4493042837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3409680811
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -96,13 +96,17 @@ in
> [...]
> +        openFirewall = lib.mkIf cfg.openFirewall true;
> +        publish = {
> +          enable = true;
> +          userServices = true;
> +        };
>        };
> +
> +      music-assistant.providers = cfg.package.providersBuiltins;

I think we should just concat that on top of providers in `finalPackage` instead of setting this down here.
