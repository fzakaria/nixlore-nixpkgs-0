From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dolibarr: support PostgreSQL + H2O
Date: Sat, 11 Oct 2025 08:36:16 +0000
Message-ID: <449173.rc2422616280@nixpkgs.nixlore.dev>
In-Reply-To: <449173.patch.9427b8aeda42@nixpkgs.nixlore.dev>
References: <449173@nixpkgs.nixlore.dev> <449173.patch.9427b8aeda42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449173#discussion_r2422616280
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dolibarr.nix b/nixos/modules/services/web-apps/dolibarr.nix
> @@ -427,17 +519,23 @@ in
> [...]
> +        users = {
> +          dolibarr = mkIf (cfg.user == "dolibarr") {
> +            isSystemUser = true;
> +            group = cfg.group;
> +          };
> +        }
> +        // lib.optionalAttrs (cfg.h2o != null) {
> +          "${config.services.h2o.group}".extraGroups = [ cfg.group ];

Shouldn't this be `config.services.h2o.user`? (same for `nginx`).
I see that it was already `config.services.nginx.group` and not `.user`, but how does this make any sense?
