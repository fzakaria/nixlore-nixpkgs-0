From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mismatch between build-time and runtime for some Emacs builtin packages
Date: Sat, 24 Jan 2026 22:10:05 +0000
Message-ID: <483425.c3795625824@nixpkgs.nixlore.dev>
In-Reply-To: <483425@nixpkgs.nixlore.dev>
References: <483425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483425#issuecomment-3795625824
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a difficult issue to solve.

Emacs bundles a lot of Elisp packages and doesn't update them often.
I like the idea of deleting them explicitly in a `postPatch`, given that Emacs builds fine without them.
However, providing such a "naked Emacs" to end users is scary. Any person who downloads a precompiled Emacs package would expect these batteries included (to use the [Python lingo](https://docs.python.org/3/tutorial/stdlib.html#batteries-included)).
If we provide a "batteries updated" version, it can possibly break code that implicitly assumes the default batteries.

It can be even worse: Emacs can hold a more up-to-date version. Example: [eglot](https://github.com/melpa/melpa/issues/8420).

Until then, the best course of action is to treat such mismatches as upstream bugs.
