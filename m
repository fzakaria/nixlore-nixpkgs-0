From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6Packages: avoid using kdePackages
Date: Sun, 01 Nov 2026 11:03:25 +0000
Message-ID: <528151.rc4435339015@nixpkgs.nixlore.dev>
In-Reply-To: <528151.rc3520062709@nixpkgs.nixlore.dev>
References: <528151@nixpkgs.nixlore.dev> <528151.rc3520062709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528151#discussion_r4435339015
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/kquickimageeditor/default.nix b/pkgs/kde/misc/kquickimageeditor/default.nix
> @@ -1,18 +1,19 @@
> [...]
> -stdenv.mkDerivation rec {
> +mkKdeDerivation rec {
>    pname = "kquickimageeditor";
>    version = "0.6.1";
>  
> +  # Project doesn't appear in any ../../generated/sources/*.json files,
> +  # although it appears in ../../generated/projects.json and
> +  # ../../generated/dependencies.json

That's normal, some KDE projects are not shipped as part of any of the major package sets.
