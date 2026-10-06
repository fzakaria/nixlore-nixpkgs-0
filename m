From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retrom,retrom-service: init at 0.8.4
Date: Tue, 06 Oct 2026 13:14:57 +0000
Message-ID: <516038.rc4195706294@nixpkgs.nixlore.dev>
In-Reply-To: <516038.patch.13054d98adf1@nixpkgs.nixlore.dev>
References: <516038@nixpkgs.nixlore.dev> <516038.patch.13054d98adf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516038#discussion_r4195706294
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retrom-service/package.nix b/pkgs/by-name/re/retrom-service/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  inherit (retrom)
> +    version
> +    src
> +    pnpmDeps
> +    cargoDeps
> +    ;
> +
> +  cargoBuildFeatures = lib.optional withEmbeddedDb "embedded_db";

I would add `env.OPENSSL_NO_VENDOR = "1";` here.

Reason: upstream enables `openssl-sys/vendored`, so OpenSSL gets compiled in and drags gcc into the closure; this links nixpkgs `openssl` instead (`427 -> 108 MiB` for the service). Probably worth adding to `retrom` too.
