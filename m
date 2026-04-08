From: "skyethepinkcat" <skyethepinkcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlivePackages.tree-dvips:broken derivation, missing 'out' directory structure for texlive.combine
Date: Wed, 08 Apr 2026 16:07:51 +0000
Message-ID: <474987.c4207694728@nixpkgs.nixlore.dev>
In-Reply-To: <474987@nixpkgs.nixlore.dev>
References: <474987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474987#issuecomment-4207694728
X-GitHub-Login: skyethepinkcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latex packages that don't include binaries aren't intended to have "out" outputs. The following shell.nix works fine for me:
```nix
{ pkgs ? import <nixpkgs> {} }:
  pkgs.mkShell {
    nativeBuildInputs = with pkgs; [
    (texlive.withPackages (
      ps: with ps; [
        scheme-small
        tree-dvips
        kpathsea
      ]
    ))
  ];
}
```
and then running: ``nix-shell --command "kpsewhich lingmacros.sty"`` returns ``/nix/store/j33w33d7dgfx8f5pmddjr9gf1a1x1gcg-texlive-2025-r77567-env/tex/latex/tree-dvips/lingmacros.sty``
