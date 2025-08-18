From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at-spi2-core: fix systemdLibs dependency
Date: Mon, 18 Aug 2025 07:38:20 +0000
Message-ID: <433749.c3195498300@nixpkgs.nixlore.dev>
In-Reply-To: <433749@nixpkgs.nixlore.dev>
References: <433749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433749#issuecomment-3195498300
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uhm, if it is OK to merge over red, it is not OK to have this failure red…

Well, the `pull_request` target part should just not play *any* role in "required status checks". And it should just not be run at all. Then there wouldn't be any red here.

> GitHub consistently calls this failure «cancelled», and the workflow checks for «cancelled» separately from «failed». Is it likely that GitHub actually reports «failed» to the workflow here? If not, is there any case where «cancelled» should be red failure and not some kind of neutral/skipped/cancelled (whatever can be actually set)?

Yes, there are cases of cancelled that need to be red: When a job times out with the timelimit we set for each job, it will appear as cancelled. Last week we had some cases where that happened and the "required status checks" part still reported "all green". This was barely visible at all, so the current "red" reporting is much better, because these cases **need** to be hard fails.

As I said, I am working on this, so that it won't happen anymore.
