From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich-kiosk: init module
Date: Sun, 19 Oct 2025 21:39:55 +0000
Message-ID: <451977.rc2443505857@nixpkgs.nixlore.dev>
In-Reply-To: <451977.patch.a0f178530d93@nixpkgs.nixlore.dev>
References: <451977@nixpkgs.nixlore.dev> <451977.patch.a0f178530d93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451977#discussion_r2443505857
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich-kiosk.nix b/nixos/modules/services/web-apps/immich-kiosk.nix
> @@ -0,0 +1,180 @@
> [...]
> +          export KIOSK_CONFIG_FILE="$RUNTIME_DIRECTORY/config.yaml"
> +        ''}
> +        exec ${lib.getExe cfg.package}
> +      '';
> +
> +      preStart = lib.optionalString (cfg.settings != { }) ''
> +        cp ${format.generate "config.yaml" { kiosk = cfg.settings; }} "$RUNTIME_DIRECTORY/config.yaml"
> +      '';

Any reason for copyinh the config file, instead of just passing the outPath of `format.generate` as an env var?
