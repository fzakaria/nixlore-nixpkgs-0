From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sub-store: init; nixosTests.sub-store: init
Date: Tue, 06 Jan 2026 08:18:57 +0000
Message-ID: <476275.rc2664070066@nixpkgs.nixlore.dev>
In-Reply-To: <476275.rc2664021355@nixpkgs.nixlore.dev>
References: <476275@nixpkgs.nixlore.dev> <476275.rc2664021355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476275#discussion_r2664070066
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sub-store.nix b/nixos/modules/services/web-apps/sub-store.nix
> @@ -0,0 +1,158 @@
> [...]
> +
> +      If {option}`services.sub-store.mergeMode` is enabled, only
> +      {option}`services.sub-store.port` is opened. Otherwise, both
> +      {option}`services.sub-store.port` and {option}`services.sub-store.frontendPort`
> +      are opened.
> +    '';
> +
> +    environmentFile = lib.mkOption {

I prefer to retain this. While it’s possible for advanced users to handle it in `systemd.services.sub-store.serviceConfig.EnvironmentFile`, It seems good to keep our recommended options under the `services` namespace
