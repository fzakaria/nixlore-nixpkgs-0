From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: `repl` subcommand ignores git for flakes
Date: Tue, 28 Jul 2026 19:28:56 +0000
Message-ID: <545430.c5108757521@nixpkgs.nixlore.dev>
In-Reply-To: <545430@nixpkgs.nixlore.dev>
References: <545430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545430#issuecomment-5108757521
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-rebuild repl` is probably one of the least understood and tested parts from the code (at least from me). It is basically a verbatim copy of the old `nixos-rebuild` code.

I am happy to have a PR here to fix this issue though. The last time we tried to fix this issue (or at least make `repl` and `build` to work in a more consistent way) we ended up in a rabbit hole where we eventually decided to just revert the code because it broke lots of corner cases: https://github.com/NixOS/nixpkgs/pull/375493.

But to be sure, that fix was a general change how we parse Flakes, so I can definitely accept a new PR here to try to fix this issue.
