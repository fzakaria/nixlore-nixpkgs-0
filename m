From: "mishushakov" <mishushakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.e2b: 1.5.1 -> 2.35.0, python3Packages.e2b-code-interpreter: 1.5.1 -> 2.9.0
Date: Mon, 17 Aug 2026 23:24:03 +0000
Message-ID: <546306.c5321402913@nixpkgs.nixlore.dev>
In-Reply-To: <546306@nixpkgs.nixlore.dev>
References: <546306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546306#issuecomment-5321402913
X-GitHub-Login: mishushakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in `a6fab829c` — `__darwinAllowLocalNetworking = true` on `e2b`, plus the two nits from your 11 Aug review (comments hoisted out of the `''…''` strings in both `preCheck`s, and the maintainer additions split into their own commits, so the stack is now 9).

Your review also closed the one gap I had flagged as unverified: **x86_64-linux, 12/12 built**. That is worth calling out because I deliberately left out the `-Wno-error=stringop-overflow` workaround for the vendored `aws-lc-sys` that `aws-lc`, `qh3` and `albyhub` all carry on GNU compilers — I had tested that GCC 15.3 compiles it clean, but could not build on x86_64-linux to confirm. Your run confirms it.

`e2b-code-interpreter`'s Darwin failure was a cascade from `e2b`, not its own — details in the inline thread.
