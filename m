From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: use ld.bfd instead of gold
Date: Sun, 06 Dec 2026 10:55:09 +0000
Message-ID: <595942.c7456209457@nixpkgs.nixlore.dev>
In-Reply-To: <595942@nixpkgs.nixlore.dev>
References: <595942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595942#issuecomment-7456209457
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support for LLD increases the complexity of this PR. I'd prefer default to `ld.bfd` as a first, step and continuing to use `ld.gold` where necessary, i.e. ARM 32-bit. We can add support for LLD in the next step.

aarch32 support in GHC/Haskell is dubious at best, so we can probably even afford to break it on unstable, though it's always unfortunate these days due to the widespread dependency on pandoc and shellcheck.
