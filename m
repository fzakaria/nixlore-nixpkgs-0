From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Fri, 16 Jan 2026 15:21:06 +0000
Message-ID: <446307.rc2698931493@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2698931493
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -489,474 +445,432 @@ in
> [...]
> +      ++ lib.optional (cfg.settings.general.api.server.online_client.credentials_path != null) ''
> +        if ! grep -q password "${cfg.settings.general.api.server.online_client.credentials_path}";  then
> +          ${lib.getExe cscli} capi register
> +        fi
> +      ''
> +      ++ lib.optional (cfg.settings.console.tokenFile != null) ''
> +        if [ -e "${cfg.settings.console.tokenFile}" ]; then
> +          ${lib.getExe cscli} console enroll "$(cat ${cfg.settings.console.tokenFile})" --name ${cfg.name}

This largely depends on the file being readable by the systemd service and user. It would be much better to use `LoadCredential=` instead.
