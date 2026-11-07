From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fluidsynth: 2.5.6 -> 2.6.3, modernize, enable tests
Date: Sat, 07 Nov 2026 01:10:15 +0000
Message-ID: <576152.c6700127915@nixpkgs.nixlore.dev>
In-Reply-To: <576152@nixpkgs.nixlore.dev>
References: <576152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576152#issuecomment-6700127915
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick heads-up if you run into a `tzdata-2026e` build failure while testing this branch from source: upstream `tzdata` has a time-bomb in its `checkPhase` (`Makefile:1006: now.ck`).

Because `now.ck` runs `now=$(./date +%s)` (reading impure system wall-clock time instead of `$SOURCE_DATE_EPOCH`), crossing the Nov 1, 2026 DST boundary caused `checknow.awk` to start failing with:

```text
zones America/Phoenix and America/Vancouver identical from now on
zones America/Mexico_City and America/Edmonton identical from now on
zones America/Jamaica and America/Winnipeg identical from now on
make: *** [Makefile:1006: now.ck] Error 1
