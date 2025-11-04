From: "steven-michaud" <steven-michaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Tue, 04 Nov 2025 23:42:20 +0000
Message-ID: <453372.c3488408521@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3488408521
X-GitHub-Login: steven-michaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I've found an easy way to work around the bug that causes these crashes and still use LLVM 21: Just add the following to `CPPFLAGS`: `-mllvm -aarch64-enable-copy-propagation=false`.

Note that this has no effect unless you're using `-O3` optimization, and that the crashes don't happen at lower levels of optimization, or with no optimization.

For more information see https://github.com/llvm/llvm-project/pull/129889.
