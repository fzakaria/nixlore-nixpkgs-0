From: "arawup" <arawup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: 1.3 -> 1.6
Date: Tue, 28 Apr 2026 18:53:12 +0000
Message-ID: <488370.c4338189619@nixpkgs.nixlore.dev>
In-Reply-To: <488370@nixpkgs.nixlore.dev>
References: <488370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488370#issuecomment-4338189619
X-GitHub-Login: arawup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got material maker 1.6 working on my computer. I hope this helps, but for context. I'm not familiar with making nixos packages or derivation and this is my first time doing this, so double check it if used.

Here are the changes:
- I changed godot_4_5 to godot_4_6
- material maker version to 1.6 
- and added a the` ln -s "${godot_4_6.export-templates-bin}" $HOME/.local` in build phase to get rid of the missing .pck file once you start using 4.6.
  - I got that line from arrow another godot package link(https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ar/arrow/package.nix)
 
```nix
buildPhase = ''
    runHook preBuild

    export HOME=$TMPDIR
    ln -s "${godot_4_6.export-templates-bin}" $HOME/.local
    mkdir -vp build
    godot4 -v --headless --export-release 'Linux/X11' build/material-maker

    runHook postBuild
  '';
```
