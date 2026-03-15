From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matter-server: fix fetching of PAA certificates from DCL
Date: Sun, 15 Mar 2026 00:26:57 +0000
Message-ID: <499926.rc2936036991@nixpkgs.nixlore.dev>
In-Reply-To: <499926.patch.15d91b0af91b@nixpkgs.nixlore.dev>
References: <499926@nixpkgs.nixlore.dev> <499926.patch.15d91b0af91b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499926#discussion_r2936036991
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/matter-server.nix b/nixos/modules/services/home-automation/matter-server.nix
> @@ -62,41 +62,43 @@ in
> [...]
> +            --port "${(toString cfg.port)}" \
> +            --vendorid "${vendorId}" \
> +            --storage-path "${storagePath}" \
> +            --log-level "${cfg.logLevel}" \
> +            --paa-root-cert-dir "$CERT_DIR" \
> +            --ota-provider-dir "$OTA_UPDATE_DIR" \
> +            ${lib.escapeShellArgs cfg.extraArgs}
> +      '';

This could use some `lib.cli.toCommandLineGNU` where extraArgs becomes an attribute set from flag to  value.
