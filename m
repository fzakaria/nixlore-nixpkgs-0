From: "shellhazard" <shellhazard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rmfakecloud: add dataDir option
Date: Thu, 05 Mar 2026 03:47:31 +0000
Message-ID: <496769.rc2887417124@nixpkgs.nixlore.dev>
In-Reply-To: <496769.patch.8492111d057e@nixpkgs.nixlore.dev>
References: <496769@nixpkgs.nixlore.dev> <496769.patch.8492111d057e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496769#discussion_r2887417124
X-GitHub-Login: shellhazard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
> @@ -76,72 +88,88 @@ in
> [...]
> +      services.rmfakecloud = {
> +        description = "rmfakecloud remarkable self-hosted cloud";
> +
> +        environment = {
> +          STORAGE_URL = cfg.storageUrl;
> +          PORT = toString cfg.port;
> +          LOGLEVEL = cfg.logLevel;
> +          DATADIR = serviceDataDir;

apologies for the terrible diff here - the only option under `systemd.services.rmfakecloud` that has actually changed is this line.
