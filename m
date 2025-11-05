From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Wed, 05 Nov 2025 22:37:34 +0000
Message-ID: <453372.c3493891926@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3493891926
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@steven-michaud I can confirm setting both CPPFLAGS and CFLAGS fixes the issue. Do we need both or should we set CPPFLAGS only?

btw re: https://github.com/llvm/llvm-project/pull/129889 being the breaking change. Looking through the discussion there, I perceive that what we deal with is a bug that may affect more software than just Firefox. Would it make sense for Nixpkgs to revert that llvm patch in the 21th branch while it's being investigated, instead of patching just Firefox build environment?

Another question is: do you think that this bug may also affect Linux aarch64 builds? (So far we were scoping our Nixpkgs workarounds to Darwin only, but maybe we should expand it? Sadly I don't have a aarch64-linux desktop to test if the crash is present there.)
