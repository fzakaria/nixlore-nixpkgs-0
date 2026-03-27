From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Fri, 27 Mar 2026 13:36:36 +0000
Message-ID: <495256.rc3001051017@nixpkgs.nixlore.dev>
In-Reply-To: <495256.rc3001030209@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.rc3001030209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r3001051017
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,122 @@
> [...]
> +      requires = lib.optional (cfg.redis.enable && cfg.redis.createLocally) "redis-rsshub.service";
> +
> +      environment = {
> +        # Manage logs in systemd.
> +        NO_LOGFILES = "1";
> +        PORT = "1200";
> +        # Disable listen any address by default.
> +        LISTEN_INADDR_ANY = "0";

> i needed it on my homeserver

This is really a bad reason.
