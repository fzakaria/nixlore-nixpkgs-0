From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Mon, 29 Sep 2025 13:33:13 +0000
Message-ID: <446307.rc2387992598@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2387992598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -524,103 +499,102 @@ in
> [...]
> +          if ! grep -q password "${cfg.settings.general.api.server.online_client.credentials_path}";  then
> +            ${lib.getExe cscli} capi register
>            fi
>          ''
> -      ]
> -      ++ lib.optionals (cfg.settings.capi.credentialsFile != null) [
> +
> +      ++ lib.optional (cfg.settings.general.api.server.enable)

nit: the () can be omited here
