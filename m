From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: espeak-ng
Date: Wed, 24 Sep 2025 18:40:51 +0000
Message-ID: <445853.c3330205487@nixpkgs.nixlore.dev>
In-Reply-To: <445853@nixpkgs.nixlore.dev>
References: <445853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445853#issuecomment-3330205487
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reverting, the following PR:

`git revert -m 1 c90d266b5d6feda0f0c6929e21c6d39566bf0a46`

`nix build .#pkgsCross.aarch64-multiplatform.espeak-ng` - Passes

https://github.com/NixOS/nixpkgs/commit/c90d266b5d6feda0f0c6929e21c6d39566bf0a46 from this PR https://github.com/NixOS/nixpkgs/pull/439761.

`> /build/source/build/src/espeak-ng: line 1: syntax error: unexpected ")"`

Would seem to suggest that it is trying to run the aarch64 binary on a x86_64 development machine, which is cross-compiling the package.
.
@mweinelt would you have any ideas.
