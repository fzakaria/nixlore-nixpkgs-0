From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.{ghc902Binary,ghc984Binary}: don't expose
Date: Fri, 19 Dec 2025 11:22:41 +0000
Message-ID: <469851.c3674689312@nixpkgs.nixlore.dev>
In-Reply-To: <469851@nixpkgs.nixlore.dev>
References: <469851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469851#issuecomment-3674689312
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All Haskell dependencies of GHC are built from this package set (alex, happy, hadrian, …) and this can require manual intervention on occasion. Especially hadrian has a non trivial dependency closure. `make-hadrian.nix` takes care of some aspects of this, but can't/shouldn't do everything. As the binary compiler ages, we sometimes do have to introduce workarounds for certain dependencies. If you mess around with GHC or adding a new GHC downstream, it may be necessary to override stuff there.
