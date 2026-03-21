From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matter-server: fix fetching of PAA certificates from DCL
Date: Sat, 21 Mar 2026 21:32:58 +0000
Message-ID: <499926.rc2970303904@nixpkgs.nixlore.dev>
In-Reply-To: <499926.patch.15d91b0af91b@nixpkgs.nixlore.dev>
References: <499926@nixpkgs.nixlore.dev> <499926.patch.15d91b0af91b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499926#discussion_r2970303904
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/matter-server.nix b/nixos/modules/services/home-automation/matter-server.nix
> @@ -62,41 +62,52 @@ in
> [...]
> +
> +        # Create directories to hold certificates and OTA updates.
> +        CERT_DIR="$CACHE_DIRECTORY/certs"
> +        mkdir -p "$CERT_DIR"
> +        OTA_UPDATE_DIR="$CACHE_DIRECTORY/updates"
> +        mkdir -p "$OTA_UPDATE_DIR"
> +
> +        "${cfg.package}/bin/matter-server" ${

```suggestion
        "${lib.getExe cfg.package}" ${
```
