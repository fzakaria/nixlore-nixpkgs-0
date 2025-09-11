From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Thu, 11 Sep 2025 19:43:17 +0000
Message-ID: <427145.c3282399047@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3282399047
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our current haskell-updates PR (#429810) is now at significantly fewer rebuilds after the last merge of staging-next has come back to us:

> Eval Summary — Package: added 142, removed 18, changed 9343 — Rebuild: linux 9475, darwin 8056

What are our options now?

I see two of them:
- Either go back to the haskell-updates of old: One hydra job on all 4 platforms, merge directly into master, or
- Target master, but add a second hydra job. Use the small one for `release-haskell.nix` on x86_64-linux only and then run the big one based on `release.nix` on all 4 platforms once before merge into master.

What are your preferences, everyone?
