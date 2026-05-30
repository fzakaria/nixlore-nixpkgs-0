From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 30 May 2026 15:54:14 +0000
Message-ID: <461881.r4395563048@nixpkgs.nixlore.dev>
In-Reply-To: <461881@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#pullrequestreview-4395563048
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two minor but blocking things I should've spotted earlier (sorry):
- `inherit (polymc) meta` (see [comment](https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3328941014))
- multiple "fixup" commits (see below)

Also one [idea](https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3328934293) for a future update script. Let's keep that out of scope for this almost-ready PR!

---

I didn't look too closely at the commit history when reviewing before. It's very neat and tells a story of how the initial package was iterated on.

However, [`CONTRIBUTING.md`](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) states that we should avoid having commits that "fix" earlier commits in the same PR:

> - Create one commit for each logical unit.
> - If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case. Use `git rebase -i`. See [Squashing Commits](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History#_squashing) for additional information.

There's no hard line for what's a logical unit, but here I'd suggest `polymc: init at 7.0-unstable-2026-03-04` could represent the entire PR's diff.

You could also justify keeping `polymc: Add JDK25 to support Minecraft 26.1+` as a separate commit, if you want to be clear about who authored which bits. Alternatively, a `co-authored-by` tag line is also fine.

---

I'll run a nixpkgs-review-gha to double check this builds on multiple platforms. If I get chance I'll also test locally, although I'm comfortable this has already been done by others.
