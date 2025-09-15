From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: clean up 'meta = with' pattern
Date: Mon, 15 Sep 2025 07:51:10 +0000
Message-ID: <443046.c3290898374@nixpkgs.nixlore.dev>
In-Reply-To: <443046@nixpkgs.nixlore.dev>
References: <443046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443046#issuecomment-3290898374
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why nixf-diagnose --auto-fix doesn't pick up a lot of unused `meta = with ...` patterns. Also eval seems to fail, will take a look later.

I *think* you'll need to specify a long disable list for `nixf-diagnose` otherwise, it will run all the other checks (and auto-fixes) as well, right? Maybe some other check broke something.

I wonder whether we can pin the right version of `nixf-diagnose` in the refactor-tractor repo and add it to the lib-prefix command (turning it into remove-meta-with-lib or so), aka doing both steps at once?

Then it would be fully reproducible, and runnable via a single flake reference - which, importantly, is outside the nixpkgs repo, which makes it much easier to use when doing the staging merges later.
