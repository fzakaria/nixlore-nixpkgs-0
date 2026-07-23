From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantor: fix dependencies
Date: Thu, 23 Jul 2026 13:32:21 +0000
Message-ID: <544033.rc3638495220@nixpkgs.nixlore.dev>
In-Reply-To: <544033.patch.d1e64daf7486@nixpkgs.nixlore.dev>
References: <544033@nixpkgs.nixlore.dev> <544033.patch.d1e64daf7486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544033#discussion_r3638495220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/cantor/default.nix b/pkgs/kde/gear/cantor/default.nix
> @@ -12,14 +13,50 @@
>    libspectre,
>    luajit,
>    poppler,
> +  texliveSmall, # Use pkgs.cantor.override {texliveSmall = pkgs.texliveFull;} if you want.
> +  R, # Use pkgs.cantor.override {R = pkgs.rWrapper.override {packages = with pkgs.rPackages; [ ggplot2 ];};} if you want.
> +  python3, # Use pkgs.cantor.override {python3 = pkgs.python3.withPackages (ps: [ ps.matplotlib ps.plotly ps.bokeh ]);} if you want.
> +  julia, # Use pkgs.cantor.override {julia = pkgs.julia.withPackages ["GR" "Plots" "PyPlot" "Gadfly"];} if you want.

```suggestion
  texliveSmall, # Override with: cantor.override { texliveSmall = texliveFull; }
  R, # Override with: cantor.override { R.rWrapper.override { packages = with pkgs.rPackages; [ ggplot2 ]; }; } if you want.
  python3, # Override with: cantor.override { python3 = python3.withPackages (ps: with; [ matplotlib plotly bokeh ]); }
  julia, # Override with: cantor.override { julia = julia.withPackages [ "GR" "Plots" "PyPlot" "Gadfly" ];}
```
