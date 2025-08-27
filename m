From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ghc: 9.8.4 -> 9.10.3; Stackage LTS: 23.27 -> 24.9
Date: Wed, 27 Aug 2025 09:14:08 +0000
Message-ID: <429810.c3227422837@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810#issuecomment-3227422837
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have an eval error on the branch, which I is strictly speaking orthogonal to our bump, bit I am not yet sure where to open an issue for this, so I am dumping it here.

~~gi-soup2~~ libsoup_2_4 is unmaintained and marked as insecure as of https://github.com/NixOS/nixpkgs/pull/427813.

This affects the haskell packages gi-soup2 which depends on libsoup_2_4.
It also affects all packages which depend on webkitgtk_4_0, i.e. gi-webkit2, webkit2gtk3-javascriptcore, gi-javascriptcore4.
Upwards of this is primarily reflex-dom affected and everything which uses it.

I am currently trying to understand what the correct migration path is and whether it is already supported by the haskell-gi verse.

Edit: I think I figured out the correct solution in: https://github.com/reflex-frp/reflex-dom/issues/502 Please someone stop me if I am wrong.

Edit2: Note also that this is not a hold-up for this PR because this breakage already exists on master, I think.
