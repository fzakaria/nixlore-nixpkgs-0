From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Fri, 24 Oct 2025 21:58:18 +0000
Message-ID: <453372.c3445049067@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3445049067
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some web searches brought me to https://bugzilla.mozilla.org/show_bug.cgi?id=723453 that is a 13yo bug in another encoder for BMP images that stemmed from incorrect assembler generated. I wonder if we are not dealing with a similar problem here, now for arm64.

The current bisect state I have is:
- good: d3833a277156ab2df438f220291b16251b359008
- bad: 463b83a00dee9d2cd0469e85cac9464b0cb849b5

Suspiciously, the range includes llvm 19->21 bump: https://github.com/NixOS/nixpkgs/pull/407738

It also includes Darwin switch to link with system libc++: #398727
