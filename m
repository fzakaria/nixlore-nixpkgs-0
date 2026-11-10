From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dos2unix: 7.5.5 -> 7.5.7
Date: Tue, 10 Nov 2026 18:28:10 +0000
Message-ID: <586113.c6775740369@nixpkgs.nixlore.dev>
In-Reply-To: <586113@nixpkgs.nixlore.dev>
References: <586113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586113#issuecomment-6775740369
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Both `mip` variants: upstream requires `cbcbox>=2.929`, but the Nix package omits that dependency. This conclusively predates update:
```
       > Successfully built mip-1.17.6-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for mip-1.17.6-py3-none-any.whl
       >   - cbcbox not installed
       For full logs, run:
         nix log /nix/store/7qsq51yrw0abz0y22jzqsig543s4n17y-python3.13-mip-1.17.6.drv
```
- Both `pgAdmin` variants: compilation and installation succeed; the reverse-engineered SQL tests fail because generated SQL contains `SET (pg_attver=…)`. PostgreSQL 18.7 stores this internal column option, and `pgAdmin` incorrectly includes it in exported SQL. PostgreSQL’s documentation explicitly says internal options cannot be set through DDL. Database reproduction:
```
                                     version                                      
----------------------------------------------------------------------------------
 PostgreSQL 18.7 on x86_64-pc-linux-gnu, compiled by clang version 21.1.8, 64-bit
(1 row)

CREATE TABLE
 attname |      attoptions      
---------+----------------------
 id      | {pg_attver=24714784}
 label   | {pg_attver=24714784}
(2 rows)
```
