From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: use ld.bfd instead of gold
Date: Sat, 05 Dec 2026 19:40:27 +0000
Message-ID: <595942.c7444179499@nixpkgs.nixlore.dev>
In-Reply-To: <595942@nixpkgs.nixlore.dev>
References: <595942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595942#issuecomment-7444179499
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm feeling like that the ld.bfd -> lld change is only necessary for GHC 9.12 on loongarch64-linux? GHC 9.10 does not enable the medium code model (so no such relocation issues), and GHC 9.14+ uses the NCG backend...

Maybe, though Debian currently ships 9.10.3 and still has the "loongarch uses lld" logic ([link](https://salsa.debian.org/haskell-team/DHG_packages/-/blob/master/p/ghc/debian/control?ref_type=heads)). They could be wrong though.

> (Also, we're using ld.bfd on loongarch64-linux all the time, since gold isn't even supported there.)

Ah, I guess in that case it may be best to just keep LoongArch on ld.bfd for now -- even if there is an issue with relocations, it could be fixed in a follow-up PR.
