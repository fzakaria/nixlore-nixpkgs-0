From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: build librusty_v8 from source
Date: Fri, 27 Feb 2026 16:29:47 +0000
Message-ID: <489526.c3973871328@nixpkgs.nixlore.dev>
In-Reply-To: <489526@nixpkgs.nixlore.dev>
References: <489526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489526#issuecomment-3973871328
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

deno -> v8:

* `2.7.1` -> `145.0.0` - 2026-02-25
* ...
* `2.6.7` -> `145.0.0` - 2026-01-29
* ...
* `2.6.0` -> `142.2.0` - 2025-12-10
* ...
* `2.5.7` -> `140.2.0` - 2026-01-27 (must have had a backport)
* ...
* `2.3.2` -> `137.1.0` - 2025-05-16
* ...
* `2.2.8` -> `135.1.0` - 2025-04-05
* ...
* `2.2.5` -> `135.0.0` - 2025-03-21
* ...
* `2.2.3` -> `134.5.0` - 2025-03-05
* ...
* `2.2.0` -> `134.4.0` - 2025-12-10
* ...
* `2.0.0` -> `0.106.0` - 2025-02-19
* ...
* `1.46.3` -> `0.105.0` - 2024-09-04

Collected manually so I've probably skipped some.

Brioche is using a copy of rustyv8 that deno hasn't used in over a month but maybe acceptable.
Their latest has `145.0.0` but for some reason no new releases since 2025-11-02 so I think it should really use unstable.

The rest are **crazy** old and need to be updated upstream, patched to use newer versions in nixpkgs, or go.

So in short, if we could have the max last 3 versions used by deno & also keep this out of the main packages list then it means if everything is on latest we'll only build it once anyway.
We could also remove the unused nix but I'm not super bothered if it won't just auto build them all even if unused.
