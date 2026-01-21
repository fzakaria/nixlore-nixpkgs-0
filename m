From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cargo c setup hook
Date: Wed, 21 Jan 2026 17:33:09 +0000
Message-ID: <482280.c3779954395@nixpkgs.nixlore.dev>
In-Reply-To: <482280@nixpkgs.nixlore.dev>
References: <482280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482280#issuecomment-3779954395
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure I understand why one should use the hooks with buildRustPackage. Doesn't cargo-cbuild build the package without needing Cargo to build it first? You manually disable `cargo build`, but if you just override the build hook it will work as intended.
> 
> These should also pull in Cargo and Rustc because this hooks must be able to be used in normal `stdenv.mkDerivation`-based derivations.

In my opinion these hooks should be designed to be flexible enough to be used with either `buildRustPackage` or `stdenv.mkDerivation`, to enable building of either Rust binaries, C interface libraries, or both in the same derivation.
