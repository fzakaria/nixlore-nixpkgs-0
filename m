From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Sun, 07 Sep 2025 16:05:26 +0000
Message-ID: <440410.c3263872803@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3263872803
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would using the 9.8.4 source build a la [#440794 (comment)](https://github.com/NixOS/nixpkgs/pull/440794#issuecomment-3263857672) work here?

Don't have the error message at hand anymore, but pretty sure it would not. It was a haskell failure about an ambiguous identifier or something. I think the haskell deps that 9.8 is shipping cause that and this needs a fix. There is probably a simple patch to apply from upstream to fix that, but there might be more afterwards.

> I’m still not convinced wrt the value anyone is going to get out of pinning 9.10.1 once 9.10.2 is the default (as opposed to pinning 9.8 or whatever)

I understand the reasoning to be, that if you're going to use GHC 9.10, but you are hitting one of these regressions that .2 has over .1, you can go back to .1 to avoid that regression without changing all your dependencies and a major version of the compiler. You might already be way past the point of switching to GHC 9.10 when you're hitting that regression, so going back might not be feasible.

(I'd argue that in this case the very change you're looking at when suddenly hitting that regression will then have to wait or be done differently, but that's just my opinion.)
