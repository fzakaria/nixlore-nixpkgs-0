From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cargo c setup hook
Date: Wed, 21 Jan 2026 18:06:25 +0000
Message-ID: <482280.c3780230224@nixpkgs.nixlore.dev>
In-Reply-To: <482280@nixpkgs.nixlore.dev>
References: <482280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482280#issuecomment-3780230224
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These should also pull in Cargo and Rustc because this hooks must be able to be used in normal `stdenv.mkDerivation`-based derivations.

I can't imagine a situation where one would want to use cargo-c outside of `buildRustPackage`. Why support using cargo-c with a regular `stdenv.mkDerivation`?

Secondly, should cargo-c actually propagate cargo as a dependency? It might be more flexible if one provided there own cargo and cargo-c simply assumed cargo is already present. Though I'm not sure what's the preferred approach to handling these types of dependencies in nixpkgs.
