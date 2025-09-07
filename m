From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Sun, 07 Sep 2025 10:46:47 +0000
Message-ID: <440410.c3263684676@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3263684676
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The drop for `ghc963Binary` is blocked by the drop of GHC 9.10.1 in #439323, because the latter fails to build via `ghc984Binary`.

Thus I dropped that commit again and parked it on a local branch for now.

Imho, we should proceed with this PR as originally opened: Just dropping GHC 9.6.3 and changing the bootstrap for darwin from 9.6.3 to 9.6.7. This was already confirmed working. The other two cases that I couldn't test have been dropped (powerpc64le) or will be dropped soon (armv7l) anyway.

(will rebase after the removal of the armv7l stuff is through)
