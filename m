From: "steven-michaud" <steven-michaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Mon, 27 Oct 2025 20:33:12 +0000
Message-ID: <453372.c3453195979@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3453195979
X-GitHub-Login: steven-michaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These crashes are definitely caused by a bug in LLVM 21. I'm able to trigger them in Firefox trunk builds by building with its `clang` and `lld`. For more information see https://bugzilla.mozilla.org/show_bug.cgi?id=1995582#c16.

For what it's worth, the crashes don't happen building with LLVM 20.

I haven't yet found the bug in LLVM 21. I'll be looking for it, but that may take a while.
