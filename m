From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: clean up 'meta = with' pattern
Date: Tue, 30 Sep 2025 12:05:08 +0000
Message-ID: <443046.c3351702852@nixpkgs.nixlore.dev>
In-Reply-To: <443046@nixpkgs.nixlore.dev>
References: <443046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443046#issuecomment-3351702852
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Responding to your latest matrix comment: This is fantastic work, @booxter. I have rebased https://github.com/technowledgy/refactor-tractor/pull/14 to make use of the nixf-diagnose update supporting `--auto-fix` and `--only`. This will still require changes before we can actually follow through, because the script must be able to operate on single files, not only the full repo (this is to be able to use this in a custom merge driver, to be able to bring this change across periodic merges on staging etc.). I will deal with that part.

I had also rebased your `nixd-hacks` branch, but couldn't push to it, because this was not open as a PR somewhere. When I ran this, I got the following numbers for `meta = with lib;`:
- 17.826 before
- 12.554 without nixd hack
- 141 with nixd hack

This is then on a scale that becomes manageable to go through manually at the end.

Of course there is also still a number of `with pkgs.lib;`, but I suggest we deal with these separately, when have the first part done, to reduce complexity.

I did not go through your [nixd changes](https://github.com/nix-community/nixd/compare/main...booxter:nixd:main) in detail, but if I understand correctly the idea is to explicitly mark identifiers within `maintainers`, `teams` and `platforms` when they are inside their respective `with lib.maintainers` etc. clauses - and then not have them "count against" the determination of whether `with lib;` is unused or not. This is a great approach, that I have high confidence in.
