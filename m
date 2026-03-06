From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/lint-commits: error when conventional commit format is used
Date: Fri, 06 Mar 2026 03:02:50 +0000
Message-ID: <495531.r3900947327@nixpkgs.nixlore.dev>
In-Reply-To: <495531@nixpkgs.nixlore.dev>
References: <495531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495531#pullrequestreview-3900947327
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other than `perf`, I didn't find any package conflicts. But this does seem a little fragile. Some of these prefixes seem like names a valid package or a top-level directory _could_ use in the future.[^1]

If we had the commit's file diff[^2] we could cross-reference and ignore any suspicious prefixes that intersect with root path-segments or pkgs/by-name package paths. That may be a bit overkill, but it'd certainly be less fragile.

[^1]: Possible, but probably unlikely for _most_ of them.
[^2]: with some refactoring, I suspect `getCommitMessagesForPR` could return each commits' touched files without much additional work.
