From: "ConcurAc" <ConcurAc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retrom,retrom-service: init at 0.8.4
Date: Sun, 11 Oct 2026 12:37:40 +0000
Message-ID: <516038.rc4241590673@nixpkgs.nixlore.dev>
In-Reply-To: <516038.rc4195706294@nixpkgs.nixlore.dev>
References: <516038@nixpkgs.nixlore.dev> <516038.rc4195706294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516038#discussion_r4241590673
X-GitHub-Login: ConcurAc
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

I noticed the binary size only shrunk by approx 10MB using `OPENSSL_NO_VENDOR=1` for both service and client so I think just copying  `dist` is where the massive drop in size comes from in the service.
