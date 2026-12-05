From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: use ld.bfd instead of gold
Date: Sat, 05 Dec 2026 13:10:37 +0000
Message-ID: <595942.c7438526816@nixpkgs.nixlore.dev>
In-Reply-To: <595942@nixpkgs.nixlore.dev>
References: <595942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595942#issuecomment-7438526816
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm feeling like that the ld.bfd -> lld change is only necessary for GHC 9.12 on loongarch64-linux? GHC 9.10 does not enable the medium code model (so no such relocation issues), and GHC 9.14+ uses the NCG backend...

(Also, we're using ld.bfd on loongarch64-linux all the time, since gold isn't even supported there.)
