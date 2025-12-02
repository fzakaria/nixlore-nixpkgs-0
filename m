From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich-kiosk: init module
Date: Tue, 02 Dec 2025 18:09:29 +0000
Message-ID: <451977.rc2582299625@nixpkgs.nixlore.dev>
In-Reply-To: <451977.patch.a0f178530d93@nixpkgs.nixlore.dev>
References: <451977@nixpkgs.nixlore.dev> <451977.patch.a0f178530d93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451977#discussion_r2582299625
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich-kiosk.nix b/nixos/modules/services/web-apps/immich-kiosk.nix
> @@ -0,0 +1,165 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.immich-kiosk = {
> +      description = "Immich Kiosk slideshow service";
> +      after = lib.mkIf config.services.immich.enable [ "immich-server.service" ];

It shouldn't matter whether such a service exists and is enabled, does it?
```suggestion
      after = [ "immich-server.service" ];
```
