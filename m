From: "hesprs" <hesprs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: server error after sending prompt
Date: Fri, 18 Sep 2026 13:27:30 +0000
Message-ID: <563241.c5730672078@nixpkgs.nixlore.dev>
In-Reply-To: <563241@nixpkgs.nixlore.dev>
References: <563241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563241#issuecomment-5730672078
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding:

Bun 1.4.1 was [released in September 4, 2026](https://bun.com/blog/bun-v1.4.1), with 1.4.2 on the day right next to it; from then on people began to use Bun 1.4.1 & 1.4.2 to compile Bun from source. Bun 1.4.1 involved a change in code splitting and a circular import in OpenCode source no longer resolves, which causes the server error all of you have seen.

Several days ago, the Bun 1.4.2 update (authored by me) got merged into `nixpkgs` repo: https://github.com/NixOS/nixpkgs/pull/556047. Almost at the same time, Homebrew core OpenCode also starts to compile with Bun 1.4.2. This is the exact timing when people burst into reporting this bug.

At the meantime, OpenCode still uses Bun 1.3.14 to create its GitHub and npm releases, so OpenCode installed from GitHub releases or npm never has this issue.

The reason why @ser (misled by https://github.com/anomalyco/opencode/issues/48645#issuecomment-5679116935) said it was fixed in 1.18.31 is not because it is truly fixed, but that misleading commenter firstly tried to use Homebrew core OpenCode (which builds OpenCode from source, also infected), then he switched to the OpenCode-maintained Homebrew tap (which uses the built binaries in GitHub releases directly, so no bug). OpenCode coincidentally updated from 1.18.30 to 1.18.31 during that period, so that commenter misattributed the fix to 1.18.31.

Two days ago, a Homebrew OpenCode maintainer merged https://github.com/Homebrew/homebrew-core/pull/311502, which workedaround this issue by disabling code splitting. Today #564101 also get merged, which uses the same workaround.

I believe the root cause of the bug stays at OpenCode side; and that will surface once OpenCode officially start to use Bun 1.4.1+ to compile. The true fix remains in https://github.com/anomalyco/opencode/pull/48397 -> `packages/core/src/filesystem/search.ts` with only 8-line-diff (other changes in that PR are all tests and verification).

Once OpenCode fixes it upstream, the workaround introduced in #564101 could be removed.
