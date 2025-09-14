From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jemalloc: 5.3.0 -> 5.3.0-unstable-2025-09-12
Date: Sun, 14 Sep 2025 21:33:49 +0000
Message-ID: <443000.c3289922424@nixpkgs.nixlore.dev>
In-Reply-To: <443000@nixpkgs.nixlore.dev>
References: <443000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443000#issuecomment-3289922424
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not that unknown – it was [deprecated upstream](https://jasone.github.io/2025/06/12/jemalloc-postmortem/), some time after the author left Facebook.

Ah, I wasn't aware of that since there was no mention on the README for the original jemalloc repo.

> I‘m a bit concerned about
> 
> > as a result of recent changes within Meta we no longer have anyone shepherding long-term jemalloc development with an eye toward general utility.
> 
> as my experience maintaining Facebook libraries in‐tree has been extremely painful precisely due to their lack of concern for out‐of‐Facebook‐monorepo users

Yeah, I've been made aware of that as well. I noticed in the post that the author considers jemalloc to be "done" despite it having many issues still open. To note, the 64k page size support was also broken as evident by the issue I opened.

> but the fixes this picks up seem good and Facebook is the only upstream left standing. Over time I guess projects will probably phase out their dependency on `jemalloc`.

Hopefully, I think this PR is at least a solution for now. If enough packages drop jemalloc, we might be able to remove jemalloc from nixpkgs in the future. However, it's clear by the labels that it is quite load bearing at the moment.
