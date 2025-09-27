From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 27 Sep 2025 13:06:45 +0000
Message-ID: <446307.rc2384161176@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2384161176
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -592,9 +547,9 @@ in
>            fi
>          ''
>        ]
> -      ++ lib.optionals (cfg.settings.capi.credentialsFile != null) [
> +      ++ lib.optionals (cfg.settings.general.api.server.online_client.credentials_path != null) [
>          ''
> -          if ! ${lib.getExe pkgs.gnugrep} -q password "${cfg.settings.capi.credentialsFile}" ]; then
> +          if ! ${lib.getExe pkgs.gnugrep} -q password "${cfg.settings.general.api.server.online_client.credentials_path}" ]; then

There is a typo: `if ! ... ]; then` -> `if ! ...; then`
