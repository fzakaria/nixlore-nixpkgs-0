From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 27 Dec 2025 18:42:36 +0000
Message-ID: <446307.rc2649271566@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2649053084@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2649053084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2649271566
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -489,182 +398,189 @@ in
> [...]
> +          }"
> +      ++ lib.optional (cfg.settings.general.api.server.online_client.credentials_path != null) ''
> +        if ! grep -q password "${cfg.settings.general.api.server.online_client.credentials_path}";  then
> +          ${lib.getExe cscli} capi register
> +        fi
> +      ''
> +      ++ lib.optional (cfg.settings.console.tokenFile != null) ''
> +        ${lib.getExe cscli} console enroll "$(cat ${cfg.settings.console.tokenFile})" --name ${cfg.name}

`coreutils` should be already included in the shell script
