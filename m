From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: Fix cross build
Date: Mon, 26 Jan 2026 17:21:14 +0000
Message-ID: <484078.rc2728525376@nixpkgs.nixlore.dev>
In-Reply-To: <484078.patch.730c9218456c@nixpkgs.nixlore.dev>
References: <484078@nixpkgs.nixlore.dev> <484078.patch.730c9218456c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484078#discussion_r2728525376
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
> @@ -83,10 +83,10 @@ lib.warnIf (withDocs != null)
> [...]
> +    # Once Cross is built with a newer version of Clang, this hack
>      # should be removed.
>      +
> -      lib.optionalString (stdenv.hostPlatform.isFreeBSD && stdenv.hostPlatform != stdenv.buildPlatform)
> +      lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform)
>          ''
>            -std=c23
>          '';

If we're going to do this, I'd prefer we just do it for all builds so we have less divergence between cross and native.
