From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alice-tools: move to by-name, modernize
Date: Wed, 31 Dec 2025 15:11:20 +0000
Message-ID: <474910.rc2655532059@nixpkgs.nixlore.dev>
In-Reply-To: <474910.patch.8269f796304b@nixpkgs.nixlore.dev>
References: <474910@nixpkgs.nixlore.dev> <474910.patch.8269f796304b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474910#discussion_r2655532059
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alice-tools/package.nix b/pkgs/by-name/al/alice-tools/package.nix
> @@ -79,13 +83,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    wrapQtApp $out/bin/galice
>    ''
>    + ''
>  
>      runHook postInstall
>    '';
>  
> +  dontWrapQtApps = !withGUI;

Why do we special-case the non-Qt variant when that one doesn't even include `wrapQtAppsHook`? Pointless.
