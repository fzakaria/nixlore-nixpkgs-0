From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: remove tlType, make tlDeps into a function
Date: Mon, 23 Mar 2026 11:04:12 +0000
Message-ID: <502036.c4109772358@nixpkgs.nixlore.dev>
In-Reply-To: <502036@nixpkgs.nixlore.dev>
References: <502036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502036#issuecomment-4109772358
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like `pkgs.texlive.combine { inherit (pkgs.texlive) scheme-infraonly; inherit (pkgs) auto-multiple-choice; }` works on `master`, but fails on this PR with

Right, auto-multiple-choice does not work until you also apply #500729, because it doesn't have a `.tex` output _yet_. Can you please test it after rebasing on top of your PR?

At any rate, there may be people passing non-`.tex`-equipped packages to `texlive.combine`, so I will update the PR to not require a `.tex` output (probably by generating an attribute set carrying its dependencies, like we do with `fakeTeX` in `build-texlive-package.nix`).
