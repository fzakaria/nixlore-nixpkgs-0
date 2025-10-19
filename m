From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich-kiosk: init module
Date: Sun, 19 Oct 2025 21:38:39 +0000
Message-ID: <451977.rc2443505450@nixpkgs.nixlore.dev>
In-Reply-To: <451977.patch.a0f178530d93@nixpkgs.nixlore.dev>
References: <451977@nixpkgs.nixlore.dev> <451977.patch.a0f178530d93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451977#discussion_r2443505450
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich-kiosk.nix b/nixos/modules/services/web-apps/immich-kiosk.nix
> @@ -0,0 +1,180 @@
> [...]
> +        assertion = cfg.immichApiKeyFile != null;
> +        message = "services.immich-kiosk.immichApiKeyFile must be set";
> +      }
> +    ];
> +
> +    systemd.services.immich-kiosk = {
> +      description = "Immich Kiosk slideshow service";
> +      after = [ "immich-server.service" ];

This should probably be conditional, as people could be using this with a remote Immich instance or with a Docker deployment.


```suggestion
      after = lib.mkIf config.services.immich.enable [ "immich-server.service" ];
```
