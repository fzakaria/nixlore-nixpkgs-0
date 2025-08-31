From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: floorp-unwrapped
Date: Sun, 31 Aug 2025 10:10:36 +0000
Message-ID: <438494.c3240020541@nixpkgs.nixlore.dev>
In-Reply-To: <438494@nixpkgs.nixlore.dev>
References: <438494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438494#issuecomment-3240020541
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is _probably_ related to https://github.com/NixOS/nixpkgs/pull/436667, as that removes some old patches for Firebox base versions < 140, and Floorp 11.30 is still on 128.x.

I've been trying to get Floorp 12.x packaged, but there are a few roadblocks - currently strongly considering if we have to replace it with a `-bin` variant.

Biggest blocker for 12.x is currently https://github.com/Floorp-Projects/Floorp/discussions/1947, which is _kinda_ solvable, but would mean potentially deviating a bit from the Firefox base revision used in upstream builds - which just causes headaches in the long-term. Pretty much the main motivation for the `-bin` build if upstream doesn't react very soon.

As their new UI is written in TypeScript and built with Deno, it also soft-depends on https://github.com/NixOS/nixpkgs/pull/419255 - it's possible, but would simplify things a lot if we had `buildDenoPackage` already.
