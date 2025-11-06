From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Thu, 06 Nov 2025 01:19:20 +0000
Message-ID: <453372.c3494374931@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3494374931
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We cannot switch to LLVM20 globally in nixpkgs. And sticking to LLVM20 just for aarch64 Firefox builds blocks progress for the package (specifically, [enabling LTO for Darwin](https://github.com/NixOS/nixpkgs/pull/457369) becomes non-obvious). This is why I'm looking for the best path to move back to LLVM21.

In theory, we could add `-mllvm -aarch64-enable-copy-propagation=false` to `CFLAGS` and `CPPFLAGS` for all `clang`-based builds. It would mean rebuilding the whole world, but perhaps it's a safer path than waiting for another app to crash because of the LLVM bug.

One complication with that is that Nixpkgs is right now in pre-release phase, so it may be not the best time to bring up such a change (considering both potential unknown impact of *disabling* the optimization globally as well as the need to rebuild all packages with new compilation flags).
