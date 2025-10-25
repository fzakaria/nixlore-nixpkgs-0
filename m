From: "steven-michaud" <steven-michaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Sat, 25 Oct 2025 22:56:07 +0000
Message-ID: <453372.c3447848356@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3447848356
X-GitHub-Login: steven-michaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The current bisect state I have is:
> 
>     * good: [d3833a2](https://github.com/NixOS/nixpkgs/commit/d3833a277156ab2df438f220291b16251b359008)
> 
>     * bad: [463b83a](https://github.com/NixOS/nixpkgs/commit/463b83a00dee9d2cd0469e85cac9464b0cb849b5)
> 
> 
> Suspiciously, the range includes llvm 19->21 bump: [#407738](https://github.com/NixOS/nixpkgs/pull/407738)
> 
> It also includes Darwin switch to link with system libc++: [#398727](https://github.com/NixOS/nixpkgs/pull/398727)

Mozilla still uses LLVM 19 (19.1.7) to build Firefox on macOS (you can see this in `about:buildconfig` in Mozilla's FF 144). But, as best I can tell, it uses the system `libc++`, same as Nix.

@booxter, can you try reverting Nix's macOS builds to LLVM 19, to see what happens?
