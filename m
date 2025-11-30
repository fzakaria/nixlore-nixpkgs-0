From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghc (armv7l cross)
Date: Sun, 30 Nov 2025 21:11:05 +0000
Message-ID: <466116.c3593404784@nixpkgs.nixlore.dev>
In-Reply-To: <466116@nixpkgs.nixlore.dev>
References: <466116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466116#issuecomment-3593404784
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think the `opt(1)` wrapper should be relevant here, since this is in `buildPackages` and not for the GHC 9.4.8 build. I believe this is the issue I described in the commit message of https://github.com/NixOS/nixpkgs/commit/b6be8a03a76d7b58d613389b6d99c92fc7c1488d, which existed prior to the LLVM bumps – it’s presumably been broken for a while, but the default GHC version bump is likely exposing it more widely.

Bumping to LLVM 21 seems like a good idea in general, but it looks like GHC upstream hasn’t done that yet? https://gitlab.haskell.org/ghc/ghc/-/issues/26564 talks about relaxing the bounds to allow it, but I couldn’t find anything else about it. Probably getting the bounds relaxed upstream and then backporting that patch is a sensible idea.
