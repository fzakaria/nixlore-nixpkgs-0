From: "tlvince" <tlvince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich-kiosk: init module
Date: Mon, 20 Oct 2025 13:01:39 +0000
Message-ID: <451977.rc2444950881@nixpkgs.nixlore.dev>
In-Reply-To: <451977.rc2443505857@nixpkgs.nixlore.dev>
References: <451977@nixpkgs.nixlore.dev> <451977.rc2443505857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451977#discussion_r2444950881
X-GitHub-Login: tlvince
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

Updated, thanks!
