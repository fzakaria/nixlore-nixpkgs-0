From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macaulay2: add darwin support
Date: Sun, 17 May 2026 22:10:07 +0000
Message-ID: <519802.c4472656747@nixpkgs.nixlore.dev>
In-Reply-To: <519802@nixpkgs.nixlore.dev>
References: <519802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519802#issuecomment-4472656747
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think [this line](https://github.com/coolcuber/nixpkgs-review-gha/actions/runs/25978294393/job/76362348774#step:6:2146) reveals the issue.  Because `getconf` couldn't be found, the documentation database files went to `/lib/share/Macaulay2/*/cache/rawdocumentation-dcba-.db` and `check_261` tries to load them from `/lib/share/Macaulay2/*/cache/rawdocumentation-dcba-8.db` (the correct path), but it didn't find them there, so it ran out of memory trying to load `Macaulay2Doc` without them (see [this comment](https://salsa.debian.org/math-team/macaulay2/-/blob/debian/latest/debian/patches/skip-failing-core-tests.patch?ref_type=heads#L35) in the Debian package).  I think we missed this because there isn't a check for `getconf` in the configuration script and on Linux `getconf` is in `glibc-bin`.
