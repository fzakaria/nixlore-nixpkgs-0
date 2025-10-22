From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich-kiosk: init module
Date: Wed, 22 Oct 2025 08:15:37 +0000
Message-ID: <451977.rc2450854947@nixpkgs.nixlore.dev>
In-Reply-To: <451977.rc2449917725@nixpkgs.nixlore.dev>
References: <451977@nixpkgs.nixlore.dev> <451977.rc2449917725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451977#discussion_r2450854947
X-GitHub-Login: tlvince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich-kiosk.nix b/nixos/modules/services/web-apps/immich-kiosk.nix
> @@ -0,0 +1,176 @@
> [...]
> +        RuntimeDirectory = "immich-kiosk";
> +        WorkingDirectory = "/run/immich-kiosk";
> +        SyslogIdentifier = "immich-kiosk";
> +        Restart = "on-failure";
> +        RestartSec = 10;
> +
> +        LoadCredential = [ "immich-api-key:${cfg.immichApiKeyFile}" ];
> +        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;

Done, thanks!
