From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: improve performance of ld-wrapper
Date: Mon, 05 Oct 2026 15:19:24 +0000
Message-ID: <553221.c5997447009@nixpkgs.nixlore.dev>
In-Reply-To: <553221@nixpkgs.nixlore.dev>
References: <553221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553221#issuecomment-5997447009
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of ideas to go further here:

- have a fast path for store paths in your batched canonicalization, those are already assumed to be canonical
- drop subshells for `checkLinkType` / `filterRpathFlags`, use globals/arrays instead of `echo $()`. This will avoid few forks per link, so a couple of ms per link.
- deduplicating the number of `-L` can help a lot, this deduplication can take place at `NIX_LDFLAGS` / `NIX_CFLAGS_COMPILE` manipulation time: at setup-hook level and this can reduce dramatically the risk of E2BIG, but it is unrelated to ld-wrapper per se.
