From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ghc: 9.8.4 -> 9.10.3; Stackage LTS: 23.27 -> 24.9
Date: Fri, 01 Aug 2025 09:48:53 +0000
Message-ID: <429810.c3143940295@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810#issuecomment-3143940295
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test suite of `say` is [broken](https://github.com/fpco/say/issues/5) because of https://github.com/haskell/text/issues/648, we could apply the corresponding patch to the text 2.1.2 core library we ship with GHC 9.10.2, 9.12.1 and 9.12.2. Since text-2.1.3 has been released, we could also wait for 9.10.3 (rc1 is [already out](https://github.com/NixOS/nixpkgs/pull/429820)) and 9.12.3.

Alternatively, we would need to apply

- https://github.com/haskell/text/commit/fd9c873d8f0f535b536cb9aa1862003ce607764c
- https://github.com/haskell/text/commit/545ad29a8e7ce35c6192ba4e033251aacebf0de7

to GHC's `text` (which effectively makes it 2.1.2, we could even bump the version number…).
