From: "hesprs" <hesprs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: use the bundled Electron in Obsidian binary instead of from nixpkgs
Date: Wed, 13 May 2026 00:09:21 +0000
Message-ID: <519466.c4435834194@nixpkgs.nixlore.dev>
In-Reply-To: <519466@nixpkgs.nixlore.dev>
References: <519466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519466#issuecomment-4435834194
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I haven't seen any mentions made by the maintainers about custom patches made on Electron.

I made this conclusion by doing experiments and control variables. The experiments are:
1. use current `nixpkgs-unstable`: spell check fails inconsistently
2. use `nixpkgs-25.11`: spell check works
3. use AppImage of the latest version of Obsidian: spell check works
4. use the derivation in this PR: spell check works

**Variables controlled**:
1. system environment
2. (in experiment 1 and 2) electron version. The version of `electron_39` are the same 39.8.9
3. (in experiment 1 and 2) derivation script. The script only varies slightly about Obsidian CLI between unstable and 25.11, doesn't affect Obsidian Electron APP.

**Deduction**:
1. near everything was the same in 2 and 4, but the bug disappears in 4.
2. the only difference between 2 and 4 (or 2 and 3) is the Electron used.
3. Electron doesn't change in 1 and 2, but the bug appears in 2.

Obviously, Electron itself is changed (I guess it was a patch by Obsidian team) between 1 and 2.

> I am sure they have interest in upstreaming any improvements they make to it.

Maybe we can try, but I think is less feasible to ask a proprietary software team about this.

> Have you tried keeping the other changes you made in this PR, but keeping `electron_39`?

I used to use an overlay: https://forum.obsidian.md/t/how-does-obsidian-linux-find-system-secret-storage/113465/2

Secret store worked, spell check still failed.

> Also: there's no need to open a new PR every time you want to change something, or a check is failing. Just amend the commits.

My bad, I'm not so skillful at rewriting Git history though.
