From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Tue, 12 Aug 2025 17:01:55 +0000
Message-ID: <431756.rc2270573243@nixpkgs.nixlore.dev>
In-Reply-To: <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.patch.7151ae1bcdc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2270573243
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -521,9 +577,9 @@ let
>              # indeed more finely than Nix knows or cares about. The `system`
>              # attribute of `buildPlatform` matches Nix's degree of specificity.
>              # exactly.
> -            inherit (stdenv.buildPlatform) system;
> +            inherit system;
>  
> -            userHook = config.stdenv.userHook or null;
> +            inherit userHook;

As per previous comment, I support removing this functionality.
