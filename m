From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers/scripts/remove-old-aliases.py: convert aliases to warnings before throwing or removing; aliases: cleanup
Date: Sun, 26 Oct 2025 16:00:39 +0000
Message-ID: <427017.c3448651842@nixpkgs.nixlore.dev>
In-Reply-To: <427017@nixpkgs.nixlore.dev>
References: <427017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427017#issuecomment-3448651842
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few thoughts:
- In #455735, `inherit` is removed to get better sorting - so I guess we don't need to add support for it here either.
- We should remove every throwing alias that was added before the 25.11 cycle.
- We should turn every non-throwing alias that was added before the 25.11 cycle into a `throw` immediately.
- We should turn every non-throwing alias that was added in the 25.11 cycle into a warning.
- The few exceptions apply, of course, where aliases are marked as "non-temporary".
