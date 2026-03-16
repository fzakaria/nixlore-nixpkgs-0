From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Mon, 16 Mar 2026 06:10:46 +0000
Message-ID: <495256.rc2938354809@nixpkgs.nixlore.dev>
In-Reply-To: <495256.rc2938166254@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.rc2938166254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r2938354809
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,141 @@
> [...]
> +      requires = lib.optional (cfg.redis.enable && cfg.redis.createLocally) "redis-rsshub.service";
> +
> +      environment = {
> +        # Manage logs in systemd.
> +        NO_LOGFILES = "1";
> +        PORT = toString cfg.port;
> +        # Disable listen any address by default.
> +        LISTEN_INADDR_ANY = "0";

Listen address is a really bad idea, because rsshub doesn't support listen on a given address. It only can listen on any address or self-detected local addresses. This option is same to the rsshub's setting.
If seting listen address in nixos module, it is really confusing for users.
