From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: backport loaddefs-gen fixes
Date: Sat, 07 Nov 2026 04:41:18 +0000
Message-ID: <583977.c6702371906@nixpkgs.nixlore.dev>
In-Reply-To: <583977@nixpkgs.nixlore.dev>
References: <583977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583977#issuecomment-6702371906
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If that’s the case, consider if it would make sanse to apply them in the same order

I'm applying them in the order they're applied upstream. See https://github.com/emacs-mirror/emacs/commits/master/lisp/emacs-lisp/loaddefs-gen.el (we could fetch the patches from that mirror too if Savannah is too slow / unreliable... I think it took 5 minutes to fetch the patches here).

A bit more detail about what the patches fix:

When loaddefs-gen sees an autoload cookie on something that might be a macro, it loads the file the the autoload cookie is in (which should also load anything that file `require`s). It wants to load specifically the .el file (not the .elc file). There were two bugs:

- If the file we're loading `require`s another library that is not loaded yet, is compressed (.el.gz), and `jka-compr` hasn't been loaded yet, we fail (recursively trying to load jka-compr.el.gz to load the support for loading compressed files...). Upstream fixed this bug first, so I'm applying that patch first. But melpa2nix does not trigger this bug yet, because...
- If the file we're loading isn't on load-path, we can't load it at all. This is what the second patch I'm applying fixes (and the third fixes a regression in the second).

So the bugs are related, but melpa2nix triggers them in the opposite order from the one upstream fixed them in.

And the first and second patch touch the same code (they both change line 220 in loaddefs-gen.el): hence applying them in upstream order, not the order in which we trigger the bugs.
