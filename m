From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.{ghc902Binary,ghc984Binary}: don't expose
Date: Fri, 19 Dec 2025 12:01:53 +0000
Message-ID: <469851.c3674815665@nixpkgs.nixlore.dev>
In-Reply-To: <469851@nixpkgs.nixlore.dev>
References: <469851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469851#issuecomment-3674815665
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All Haskell dependencies of GHC are built from this package set (alex, happy, hadrian, …) and this can require manual intervention on occasion.

Ah, I see!

Would it be feasible to provide a limited package set only, aka essentially hand-pick the dependencies required for alex, happy, hadrian etc. in `configuration-ghc-9.0.x.nix` (which is only used for binary right now)? My thinking is that we don't guarantee anything about this package set anyway - and for PRs like https://github.com/NixOS/nixpkgs/pull/460053, we should not fix random packages which otherwise break Eval. On the other side, allowing recursion into the exposed attributes without random eval failures seems sensible.
