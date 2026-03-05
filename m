From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Thu, 05 Mar 2026 09:20:41 +0000
Message-ID: <490985.rc2888727701@nixpkgs.nixlore.dev>
In-Reply-To: <490985.rc2859176148@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.rc2859176148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r2888727701
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -1,168 +1,540 @@
> [...]
> +        string that ideally identifies the configuration's purpose.
> +
> +        The following files define 'services.traefik.dynamic.settings' and should be migrated:
> +          - ${
> +            concatStringsSep "\n  - " (
> +              remove ./traefik.nix (map (attr: attr.file) opt.dynamic.settings.definitionsWithLocations)
> +            )
> +          }

Why would this be a problem?
