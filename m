From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Tue, 28 Oct 2025 00:22:19 +0000
Message-ID: <453372.c3453911924@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3453911924
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I don't think we can revert the commit as-is. What we may want to do in Nixpkgs is switching - for Darwin only? - Firefox (and derivatives) to LLVM 20. It's not a completely trivial change because we seem to stick to LLVM version that `rustc` was built with, for LTO compatibility. So if we have to build FF with LLVM 20, we probably also have to pin `rustc` to LLVM 20. (Again, I don't think we can do it for `rustc` in general - but we may compile a LLVM-20 built `rustc` just for Mozilla Darwin builds and use it until LLVM 21+ fixes the issue.)

We will then also track the progress of the fix in Mozilla / LLVM bug trackers to eventually drop this special `rustc` and switch to default one.

---

I will work on a patch for the above.
