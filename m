From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval: fail on asserts when generating attrpaths
Date: Wed, 23 Jul 2025 14:29:32 +0000
Message-ID: <426629.rc2225791666@nixpkgs.nixlore.dev>
In-Reply-To: <426629.rc2224612254@nixpkgs.nixlore.dev>
References: <426629@nixpkgs.nixlore.dev> <426629.rc2224612254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426629#discussion_r2225791666
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -113,14 +113,6 @@ with pkgs;
> [...]
> -  ### Evaluating the entire Nixpkgs naively will fail, make failure fast
> -  AAAAAASomeThingsFailToEvaluate = throw ''
> -    Please be informed that this pseudo-package is not the only part
> -    of Nixpkgs that fails to evaluate. You should not evaluate
> -    entire Nixpkgs without some special measures to handle failing
> -    packages, like using pkgs/top-level/release-attrpaths-superset.nix.
> -  '';
> -

if we keep it, how much of that sentence do I take away?

> Please be informed that this pseudo-package is not the only part of Nixpkgs that fails to evaluate. You should not evaluate entire Nixpkgs without some special measures to handle failing packages, like using pkgs/top-level/release-attrpaths-superset.nix.

This file doesn't have special handling anymore, so at least the ", like using ...".

The current message was rewritten in 77d3093caa6777dd5861d6f497fee2a61480bdf9. Before, it mentioned hydra specifically. I don't think we should mention it again.

If hydra still ignores these asserts and throws, then our GHA Eval is now more strict than Hydra. That's a good thing. But it also means that the reason this attribute was introduced is now gone.

Or, to put it differently: With this PR, we *don't expect eval failures anymore*. Every eval failure that you get when evaling the entirety of nixpkgs is considered a problem, supposed to be fixed. \* That was not the case before, where some eval failures were expected and OK.

I'd argue this invalidates `throw`'s whole message. The only bit that is remaining is "this is unlikely to work, so better exit fast" - which is only in a *comment* right now, not the error message.

I think we should either remove that attribute or turn the comment into the message that is thrown.

Edit: \* that doesn't mean we actually test this in CI of course, so there surely *are* plenty of eval errors still. But they are not "OK".
