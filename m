From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olsak-grid: init
Date: Thu, 06 Aug 2026 05:48:38 +0000
Message-ID: <549695.rc3726205340@nixpkgs.nixlore.dev>
In-Reply-To: <549695.patch.e3f148998e80@nixpkgs.nixlore.dev>
References: <549695@nixpkgs.nixlore.dev> <549695.patch.e3f148998e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549695#discussion_r3726205340
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olsak-grid/package.nix b/pkgs/by-name/ol/olsak-grid/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchzip {
> +    url = "https://petr.olsak.net/ftp/olsak/grid/grid.tgz";
> +    hash = "sha256-76OxCKYDDP2y/hnH9IuElNVp57B4UE1Kgp0HRlgXZso=";
> +  };
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    cc grid.c -o grid -fno-builtin-logf -std=c89

I think cc have to be replaced with a env. variable for better compatibility with other systems and platforms.
