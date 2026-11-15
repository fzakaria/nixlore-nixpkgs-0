From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {lib,x}pdf: migrate to by-name
Date: Sun, 15 Nov 2026 16:11:37 +0000
Message-ID: <588634.rc4579153278@nixpkgs.nixlore.dev>
In-Reply-To: <588634.patch.cd33cd744842@nixpkgs.nixlore.dev>
References: <588634@nixpkgs.nixlore.dev> <588634.patch.cd33cd744842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588634#discussion_r4579153278
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xpdf/default.nix b/pkgs/applications/misc/xpdf/default.nix
> @@ -10,17 +10,11 @@
> [...]
> +  cups,
> +  freetype,
> +  qt6Packages,
>  }:
>  
> -assert enableGUI -> qtbase != null && qtsvg != null && freetype != null;
> -assert enablePDFtoPPM -> freetype != null;
> -assert enablePrinting -> cups != null;

Why those things were removed ? As far as I know, moving something to `by-name` does not mean to remove them. It's out of scope of the commit.
