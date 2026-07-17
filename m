From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libertinus: use installFonts
Date: Fri, 17 Jul 2026 21:07:43 +0000
Message-ID: <515634.c5007485938@nixpkgs.nixlore.dev>
In-Reply-To: <515634@nixpkgs.nixlore.dev>
References: <515634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515634#issuecomment-5007485938
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a self-contained reproducer
```nix
let
  nixpkgs = builtins.fetchTarball
    { name = "nixos-26.05.4193.a50de1b7d8a5";
      url = "https://github.com/NixOS/nixpkgs/archive/a50de1b7d8a5.tar.gz";
      sha256 = "1ks8s77y6021ryqfmw2qayqhnij2yrxl81yh1lbk51cjkbd6vjds";
    };

  pkgs = import nixpkgs
    { overlays =
      [ (self: super:
        { libertinus = super.libertinus.overrideAttrs (old:
            { outputs = old.outputs ++ [ "ttf" ];
              postInstall =
                ''
                  mkdir -p "$ttf/share/fonts/"
                  mv "$out/share/fonts/truetype" "$ttf/share/fonts/"
                '';
            });
        })
      ];
    };

  example-tex = pkgs.writeText "example.tex" ''
    \documentclass{article}

    \usepackage{amsmath,amssymb}
    \usepackage{unicode-math}
    \setmainfont{Libertinus Serif}
    \setmathfont{Libertinus Math}

    \begin{document}

    To get to that we need some important definitions first. The vector
    potential $\mathbf A$ in the \textit{Clebsh representation} is
    $$
      \mathbf A = χ∇θ + ψ∇φ + ∇g
    $$
    where $θ,φ$ are the poloidal and toroidal angles, $g$ is an arbitrary
    function (a \textit{gauge} potential) and $χ,ψ$ turn out to be the fluxes of
    the toroidal and poloidal magnetic field divided by $2π$.
    Using some vector calculus identities the magnetic field becomes $\mathbf
    B = ∇×\mathbf A = ∇χ×∇θ + ∇ψ×∇φ$, which simplifies further by the fact
    that there is no radial component:
    $$
      \mathbf B = \underbrace{F(ψ)∇φ}_{\mathbf B_φ}
              + \underbrace{∇ψ×∇φ.}_{\mathbf B_θ}
    $$
    This is the standard way to write the magnetic field in a
    tokamak: here we introduced the \textit{poloidal current function}
    $F(ψ)=RB_φ=μ₀I(ψ)/2π$; this is just the poloidal current as function of
    $ψ$, that acts as a radial variable.

    \end{document}
  '';

in

pkgs.stdenvNoCC.mkDerivation {
  name = "reproducer";

  nativeBuildInputs = [
    (pkgs.texlive.withPackages (t: [
        t.xetex t.unicode-math
        t.amsmath t.amsfonts
     ]))
  ];

  dontUnpack = true;

  env.FONTCONFIG_FILE = pkgs.makeFontsConf {
    fontDirectories = [ pkgs.libertinus ];
    impureFontDirectories = [ ];
  };

  buildPhase = ''
    cp ${example-tex} example.tex
    xelatex -interaction=nonstopmode example.tex
  '';

  installPhase = ''
    install -Dt "$out/" example.pdf
  '';

}
```
If you remove the overlay you will see the math font is replaced by the lmodern fallback and unicode-math logs
```
reproducer> Package unicode-math Warning: The first font loaded by unicode-math must be an
reproducer> (unicode-math)                OpenType Math font (with script=math). If you
reproducer> (unicode-math)                simply want ‘the default’ before loading
reproducer> (unicode-math)                supplementary fonts over the top for certain
reproducer> (unicode-math)                ranges, use:
reproducer> (unicode-math)                  \setmathfont{latinmodern-math.otf}
```
