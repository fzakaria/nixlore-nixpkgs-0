From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-26.05] python3Packages.fastmcp: apply upstream teardown fix for anyio >= 4.14
Date: Fri, 30 Oct 2026 01:31:57 +0000
Message-ID: <580411.c6512719538@nixpkgs.nixlore.dev>
In-Reply-To: <580411@nixpkgs.nixlore.dev>
References: <580411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580411#issuecomment-6512719538
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at it a bit closer, and looks like on master we "fixed" the failures by disabling the tests: https://github.com/NixOS/nixpkgs/pull/537770 Since then, master version was bumped past the fix, so we can probably re-enable the tests there.

We could backport the master fix which would resolve the build failure, but it would still leave the code broken. Hence this fix here seems more reasonable, even though it's not a clean backport.
