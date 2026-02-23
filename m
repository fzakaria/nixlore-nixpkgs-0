From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/searx: fix config file locations, modernize and harden service
Date: Mon, 23 Feb 2026 00:56:45 +0000
Message-ID: <450453.rc2838734746@nixpkgs.nixlore.dev>
In-Reply-To: <450453.patch.d78b9e46d5d6@nixpkgs.nixlore.dev>
References: <450453@nixpkgs.nixlore.dev> <450453.patch.d78b9e46d5d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450453#discussion_r2838734746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -345,17 +327,60 @@ in
> [...]
>            Group = "searx";
>            ExecStart = lib.getExe cfg.package;
> +
> +          CacheDirectory = "searx";
> +          CacheDirectoryMode = "0700";
> +
> +          ReadOnlyPaths = [ runDir ];
> +          ReadWritePaths = lib.optional cfg.redisCreateLocally config.services.redis.servers.searx.unixSocket;

Do we need to add settingsFile to here?
