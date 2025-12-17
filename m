From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 17 Dec 2025 23:01:03 +0000
Message-ID: <446307.rc2628918095@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2616388008@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2616388008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2628918095
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -9,20 +9,24 @@ let
> [...]
> +  localPostOverflowsS01WhitelistDir = "${localPostOverflowsDir}/s01-whitelist";
> +  localScenariosDir = "${confDir}/scenarios";
> +  localParsersS00RawDir = "${parsersDir}/s00-raw";
> +  localParsersS01ParseDir = "${parsersDir}/s01-parse";
> +  localParsersS02EnrichDir = "${parsersDir}/s02-enrich";
> +  localContextsDir = "${confDir}/contexts";
> +
> +  defaultLAPIFilename = "local_api_credentials.yaml";

or is it possible to set `rootDir` to be owned by the given `user`? Is that a bad idea?
