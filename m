From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: Fix Windows pthread handling
Date: Fri, 14 Nov 2025 12:58:57 +0000
Message-ID: <457066.r3464824898@nixpkgs.nixlore.dev>
In-Reply-To: <457066@nixpkgs.nixlore.dev>
References: <457066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457066#pullrequestreview-3464824898
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

buildRustPackage probably isn't the right place for this, because it won't end up being passed to rustc for the many packages that don't use buildRustPackage.  Ideally this is set at build time of rustc, but if not, the rustc wrapper is probably the right place.

(The existing RUSTFLAGS override for Darwin would have the same problem, and also probably cross compilation problems we've seen with RUSTFLAGS in the past, so it's not something to be emulated.)
