From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs/wrapper.nix: expose extra package binaries via PATH
Date: Tue, 12 May 2026 11:45:20 +0000
Message-ID: <519232.c4430163235@nixpkgs.nixlore.dev>
In-Reply-To: <519232@nixpkgs.nixlore.dev>
References: <519232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519232#issuecomment-4430163235
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also tackled in [marienz/nix-doom-emacs-unstraightened#117](https://github.com/marienz/nix-doom-emacs-unstraightened/pull/117) Pinging @marienz in case she wants to chime in.

(I'm a he)

My 2 cents:  the PR LGTM. Keeping PATH in sync with exec-path (like this PR does) is probably best.

When I first came across it, what nixpkgs is doing with exec-path seemed like a neat way of avoiding cluttering up $PATH when running programs / builds from within Emacs. but it's unusual enough it's brittle:

- It doesn't mix with envrc as already mentioned
- If an elisp library depends on a binary, it matters whether it invokes it exclusively through the `call-process` family of functions (in which case `exec-path` is sufficient) or also through `call-process-shell-command` and friends (in which case you need `PATH`). Libraries may use both interchangeably and behave strangely if one works but the other does not. Concrete example: [this](https://github.com/minad/consult/blob/c62e767869d640cf19c99401562f906cb20c9c55/consult.el#L5238-L5242) check for "does grep support a feature" breaks if it's only on exec-path while actually running grep with [this](https://github.com/minad/consult/blob/c62e767869d640cf19c99401562f906cb20c9c55/consult.el#L2553) code works. So it silently (slightly) misbehaves without this PR, which is hard to spot.

(Tested n-d-e-u built against this PR, exec-path now matches $PATH except for the final libexec/emacs/... entry: doesn't look like we need that one on $PATH, it has just hexlify, rcs2log and emacs.pdmp, and Emacs looks for the first two in `exec-directory` which still works. Doublechecked that hexlify actually works in a buffer where envrc dropped that last one from $PATH)
