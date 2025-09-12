From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: set sourceProvenance
Date: Fri, 12 Sep 2025 07:29:00 +0000
Message-ID: <440682.rc2343266297@nixpkgs.nixlore.dev>
In-Reply-To: <440682.patch.aea5e85af8cb@nixpkgs.nixlore.dev>
References: <440682@nixpkgs.nixlore.dev> <440682.patch.aea5e85af8cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440682#discussion_r2343266297
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -198,6 +198,9 @@ let
>        '';
>        homepage = "https://flutter.dev";
>        license = lib.licenses.bsd3;
> +      sourceProvenance =
> +        with lib.sourceTypes;
> +        if useNixpkgsEngine then [ fromSource ] else [ binaryNativeCode ];
>        platforms = [

lib.platforms.all
