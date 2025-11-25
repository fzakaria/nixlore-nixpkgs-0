From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hercules-ci-agent: Fix build on aarch64-darwin
Date: Tue, 25 Nov 2025 13:39:55 +0000
Message-ID: <463879.c3575718346@nixpkgs.nixlore.dev>
In-Reply-To: <463879@nixpkgs.nixlore.dev>
References: <463879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463879#issuecomment-3575718346
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I agree that the solution isn't pretty necessarily, but loading a Haskell program + RTS + nix libraries into a single process global symbol namespace works fine, as demonstrated by `hercules-ci-agent` itself.
If you find that still uncomfortable, I hope that it helps that at least it is targeted and won't impact anything that doesn't request this behavior.

> can't we just build `hercules-ci-agent` with GHC 9.8.4 for now?

This would require hydra to build a significant portion of this package set, whereas currently it only has to build ghc itself at this version.
