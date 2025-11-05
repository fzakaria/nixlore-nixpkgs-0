From: "steven-michaud" <steven-michaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Wed, 05 Nov 2025 23:39:27 +0000
Message-ID: <453372.c3494078544@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3494078544
X-GitHub-Login: steven-michaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad to hear that using both CPPFLAGS and CFLAGS worked. You should only need CPPFLAGS, though. That's all I needed doing a local trunk build. When you do `about:buildconfig` in this kind of build, you see that CFLAGS doesn't contain `-O3` (or any other optimizations). So the crashes shouldn't happen in anything built with CFLAGS alone, with or without the `-mllvm -aarch64-enable-copy-propagation=false` flag.

The copy propagation bug seems really bad. I'm a bit puzzled others haven't also used `git bisect` to find that commit. The crashes may be more likely in Firefox. That could explain why others have been silent. But I'm sure the crashes do effect other ARM64 apps.

I know `mov w[n],w[n]` clears the upper 32 bits of `x[n]` on Apple Silicon -- I've seen it in action. I strongly suspect this is universal to all ARM64 hardware. But I don't know for sure, and I have no way of testing. `aarch64-linux` *should* be effected, but I'm not able to find out for myself.

Unless you really need features specific to LLVM 21, it would be safest to revert to LLVM 20 on all ARM64 platforms. Reverting the copy propagation commit itself may be more trouble than it's worth. You could use the `-mllvm -aarch64-enable-copy-propagation=false` flag. But it's undocumented, and might change or disappear.
