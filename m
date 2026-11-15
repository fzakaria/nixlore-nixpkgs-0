From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {lib,x}pdf: migrate to by-name
Date: Sun, 15 Nov 2026 16:12:11 +0000
Message-ID: <588634.rc4579155477@nixpkgs.nixlore.dev>
In-Reply-To: <588634.patch.cd33cd744842@nixpkgs.nixlore.dev>
References: <588634@nixpkgs.nixlore.dev> <588634.patch.cd33cd744842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588634#discussion_r4579155477
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xpdf/package.nix b/pkgs/by-name/xp/xpdf/package.nix
> @@ -58,9 +52,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  ++ lib.optional enableGUI qtbase
> +  ++ lib.optionals enableGUI [
> +    qt6Packages.qtbase
> +    qt6Packages.qtsvg
> +  ]
>    ++ lib.optional enablePrinting cups
> -  ++ lib.optional enablePDFtoPPM freetype;
> +  ++ lib.optional (enableGUI || enablePDFtoPPM) freetype;

This is unrelated to migration to by-name, remove them or move them in their own commit.
