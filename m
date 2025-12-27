From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 27 Dec 2025 18:42:18 +0000
Message-ID: <446307.rc2649271447@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2649054039@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2649054039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2649271447
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -489,182 +398,189 @@ in
> [...]
> +          }"
> +      ++
> +        lib.optional (cfg.hub.appSecRules != [ ])
> +          "${lib.getExe cscli} appsec-rules install ${
> +            lib.strings.concatMapStringsSep " " lib.escapeShellArg cfg.hub.appSecRules
> +          }"
> +      ++ lib.optional (cfg.settings.general.api.server.online_client.credentials_path != null) ''
> +        if ! grep -q password "${cfg.settings.general.api.server.online_client.credentials_path}";  then

`grep` is read from `PATH`. `gnupgrep` is already included in this script.
