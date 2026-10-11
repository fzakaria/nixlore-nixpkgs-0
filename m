From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retrom,retrom-service: init at 0.8.4
Date: Sun, 11 Oct 2026 13:53:58 +0000
Message-ID: <516038.rc4241821269@nixpkgs.nixlore.dev>
In-Reply-To: <516038.rc4195706294@nixpkgs.nixlore.dev>
References: <516038@nixpkgs.nixlore.dev> <516038.rc4195706294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516038#discussion_r4241821269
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

Small clarification: the `427 -> 108 MiB` was the closure size, not the binary, and both builds already had the dist change. The binary only shrinks a little, but the vendored OpenSSL embeds the path to cc, which pulls all of gcc into the runtime closure (nix why-depends shows gcc-wrapper).
