From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc865Binary: drop
Date: Sat, 06 Sep 2025 16:20:13 +0000
Message-ID: <440400.rc2327840640@nixpkgs.nixlore.dev>
In-Reply-To: <440400.rc2327745650@nixpkgs.nixlore.dev>
References: <440400@nixpkgs.nixlore.dev> <440400.rc2327745650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440400#discussion_r2327840640
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -139,13 +122,7 @@ in
> [...]
> -          if stdenv.buildPlatform.isAarch32 then
> -            bb.packages.ghc8107Binary
> -          # No suitable bindists for powerpc64le
> -          else if stdenv.buildPlatform.isPower64 && stdenv.buildPlatform.isLittleEndian then
> -            bb.packages.ghc902
> -          else
> -            bb.packages.ghc902Binary;
> +          if stdenv.buildPlatform.isAarch32 then bb.packages.ghc8107Binary else bb.packages.ghc902Binary;

Okay, I guess there is a long bootstrap chain back to the existing AArch32 bindist.

I am sceptical that there is AArch32 hardware that can viably compile modern GHCs. I think that if people want to do that, the cross bindist approach is the way to go. I expect that the 8.10 bindist would work with `subopt` and could therefore be used to keep this long bootstrap chain working, but am reluctant to spend time on validating that given that even cross‐compiling to AArch32 is flaky in Nixpkgs and that using it natively has been impossible at various points in recent history. From my previous conversations with @sternenseemann I don’t remember this coming up as a concern for dropping 8.10, at least.
