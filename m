From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pterodactyl-panel: init at 1.15.1, pterodactyl-wings: init at 1.13.3, nixos/pterodactyl-{panel, wings}: init
Date: Tue, 18 Aug 2026 16:17:40 +0000
Message-ID: <456521.rc3805919103@nixpkgs.nixlore.dev>
In-Reply-To: <456521.patch.ee3ccfdce2ec@nixpkgs.nixlore.dev>
References: <456521@nixpkgs.nixlore.dev> <456521.patch.ee3ccfdce2ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456521#discussion_r3805919103
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pt/pterodactyl-panel/package.nix b/pkgs/by-name/pt/pterodactyl-panel/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    yarnLock = "${finalAttrs.src}/yarn.lock";
> +    hash = "sha256-OvoTRw66wi3zLeWUpWGHIbYFYqSYrlEOEUYJ1Hg0ApM=";
> +  };
> +
> +  env.NODE_OPTIONS = "--openssl-legacy-provider";
> +  yarnBuildScript = "build:production";
> +
> +  installPhase = ''

Do we need to `substituteInPlace` here or is it updated as part of the build process?:

https://github.com/pterodactyl/panel/blob/113ea43d0d48f48d567c9d91e4a7d5b5bb8876e3/config/app.php#L13
