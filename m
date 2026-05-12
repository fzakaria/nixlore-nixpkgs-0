From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmake: fix cross
Date: Tue, 12 May 2026 06:21:19 +0000
Message-ID: <462500.rc3224136488@nixpkgs.nixlore.dev>
In-Reply-To: <462500.patch.8a93a5d60f68@nixpkgs.nixlore.dev>
References: <462500@nixpkgs.nixlore.dev> <462500.patch.8a93a5d60f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462500#discussion_r3224136488
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmake/package.nix b/pkgs/by-name/bm/bmake/package.nix
> @@ -88,13 +88,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      ''
> +        runHook preInstall
> +        # Manual install for cross-compilation (boot-strap tries to execute the cross-compiled binary)
> +        install -Dm755 bmake $out/bin/bmake
> +        install -Dm644 bmake.1 $man/share/man/man1/bmake.1
> +        mkdir -p $out/share/mk
> +        cp -r mk/* $out/share/mk/
> +        runHook postInstall

If we have to write this out anyway, maybe it would be better to just always do it, so cross doesn't regress?
