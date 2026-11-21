From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mole-cleaner: 1.58.0 -> 1.74.0
Date: Sat, 21 Nov 2026 10:42:19 +0000
Message-ID: <590211.c7061415118@nixpkgs.nixlore.dev>
In-Reply-To: <590211@nixpkgs.nixlore.dev>
References: <590211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590211#issuecomment-7061415118
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @dnlzro, i don't have the hardware to build this locally, but looks like the new tests in cmd/analyze exec /usr/bin/du and /usr/bin/plutil directly, which aren't reachable in the darwin sandbox, so they die with operation not permitted.

Judging by the log the failing ones are:

- TestGetDirectorySizeFromDu*
- TestSimulatorMetadataXMLAndBinary
- TestOldDownloadsStopsAtMountPoints
- TestHomeOverviewDeduplicatesHardlinks
- TestUserLibraryOverviewDeduplicatesHardlinks
- TestDuIgnoresUseSystemDuWhenGNUDuIsFirstInPath

Adding them to the existing -skip in checkFlags should fix it, same reason as the ones already there. can't confirm that list is complete tho.
