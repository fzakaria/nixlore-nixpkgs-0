From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostel: 0.59.0 -> 0.67.0; add deejayem to maintainers
Date: Thu, 26 Nov 2026 12:49:33 +0000
Message-ID: <592200.c7192510302@nixpkgs.nixlore.dev>
In-Reply-To: <592200@nixpkgs.nixlore.dev>
References: <592200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592200#issuecomment-7192510302
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the changes like this:

```bash
gh pr co 592200 --worktree pr-592200
nix shell --impure --expr '
    let
      pkgs = import ./. {};
    in
      (pkgs.emacsPackagesFor pkgs.emacs-pgtk).emacsWithPackages
        (epkgs: [ epkgs.ghostel ])
  '
emacs --eval '(use-package ghostel)'
```
and running `M-x ghostel`.
Tested basic functionality.
