From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlivePackages.tree-dvips:broken derivation, missing 'out' directory structure for texlive.combine
Date: Sat, 18 Apr 2026 11:57:50 +0000
Message-ID: <474987.c4273587409@nixpkgs.nixlore.dev>
In-Reply-To: <474987@nixpkgs.nixlore.dev>
References: <474987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474987#issuecomment-4273587409
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Cleaning up open '6.topic: TeX' issues and PRs.) The lack of 'out' output is intentional, as the content of those derivations has a special folder structure that can only be used with `texlive.withPackages` and `texlive.combine`. tree-dvips seems to work fine with both `texlive.withPackages` and `texlive.combine`:
```nix
texlive.combine { inherit (texlive.pkgs) scheme-minimal tree-dvips; }
```
so I'll close this issue.
