From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniux: 0.10.0 -> 0.12.0
Date: Sun, 31 May 2026 10:23:21 +0000
Message-ID: <525531.c4586407546@nixpkgs.nixlore.dev>
In-Reply-To: <525531@nixpkgs.nixlore.dev>
References: <525531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525531#issuecomment-4586407546
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume it is necessary because the Nix builder uses a custom temp directory outside of /tmp?

No, the build itself works fine. This just showed up in nixpkgs-review environment, because it uses the TMPDIR environment variable. Probably to make cleanup easier after the review is done.

Running `nix run nixpkgs#nixpkgs-review -- pr 525531` creates a temporary worktree, where it checks out the PR and attempts to build all packages affected by the change. It then drops you in a shell where you can access the results, build logs, and a summary report. When you exit the shell it cleans everything up. (See https://github.com/Mic92/nixpkgs-review. I like it to quickly check PRs.)

I think mounting a tmpfs over /tmp in the namespace is good. I just think the TMPDIR variable should be unset. At least when it points to a subdirectory of /tmp, because from inside the namespace this directory does not exist and may lead to problems.

I can attempt to write a proper patch. The venn diagram of users caring about that and me is probably a circle. :)

---

To show that TMPDIR is not a niche feature:
- "TMPDIR This variable shall represent a pathname of a directory made available for programs that need a place to create temporary files." (https://pubs.opengroup.org/onlinepubs/9799919799/)
- A bunch of software in debian uses it: https://codesearch.debian.net/search?literal=1&q=TMPDIR&perpkg=1
- For "give me a temporary file/directory" functionality it is used in at least rust, golang, and python standard library. 
- It even has a wikipedia page: https://en.wikipedia.org/wiki/TMPDIR
