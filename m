From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Wed, 21 Jan 2026 18:23:13 +0000
Message-ID: <481927.rc2713812831@nixpkgs.nixlore.dev>
In-Reply-To: <481927.rc2713007951@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.rc2713007951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2713812831
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pdfding.nix b/nixos/modules/services/web-apps/pdfding.nix
> @@ -0,0 +1,459 @@
> [...]
> +    users.groups.${cfg.group} = { };
> +
> +    services.pdfding.envFiles = [ envFile ];
> +
> +    systemd.services.pdfding = {
> +      description = "PdfDing Web Service";
> +      after = [ "network.target" ];
> +      bindsTo = lib.optionals (usePostgres && cfg.database.createLocally) [ "postgresql.target" ];

Could explain why not? I thought bindsTo means this service would be safe from postgresql service's lifecycle changes.

some uses in nixpkgs
```console
nixos/modules/services/web-apps/keycloak.nix
637:        bindsTo = [ "postgresql.target" ];

nixos/modules/services/web-apps/discourse.nix
715:        bindsTo = [ "postgresql.target" ];

nixos/modules/services/web-apps/dependency-track.nix
544:      bindsTo = [ "postgresql.target" ];

nixos/modules/services/web-apps/sharkey.nix
280:          bindsTo = [ "postgresql.target" ];

nixos/modules/services/search/nominatim.nix
234:        bindsTo = lib.optionals localDb [ "postgresql.service" ];

nixos/modules/services/misc/gitlab.nix
1300:        bindsTo = [ "postgresql.target" ];
```
