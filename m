From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cargo c setup hook
Date: Wed, 21 Jan 2026 16:42:57 +0000
Message-ID: <482280.r3688237855@nixpkgs.nixlore.dev>
In-Reply-To: <482280@nixpkgs.nixlore.dev>
References: <482280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482280#pullrequestreview-3688237855
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not sure I understand why one should use the hooks with buildRustPackage. Doesn't cargo-cbuild build the package without needing Cargo to build it first? You manually disable `cargo build`, but if you just override the build hook it will work as intended. 

These should also pull in Cargo and Rustc because this hooks must be able to be used in normal `stdenv.mkDerivation`-based derivations.
