From: "b1tflyyyy" <b1tflyyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_pgadmin4_9.14_=E2=86=92_9.17?=
Date: Wed, 30 Sep 2026 15:08:37 +0000
Message-ID: <553627.c5914049182@nixpkgs.nixlore.dev>
In-Reply-To: <553627@nixpkgs.nixlore.dev>
References: <553627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553627#issuecomment-5914049182
X-GitHub-Login: b1tflyyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPD:

New problem with pgadmin4 9.14 on NixOS unstable ->

The build fails with:
TypeError: 'tuple' object does not support item assignment

The error comes from:
```
pgadmin/utils/driver/psycopg3/encoding.py:64
psycopg._encodings.py_codecs[key] = python_encoding
```
It looks like pgadmin4 9.14 does not work with the current psycopg version in nixpkgs.
Because of this, `pgadmin4` cannot be built and my Home Manager generation also fails.
Updating pgadmin4 or using a compatible psycopg version should fix the problem.

Build log:
```
pgadmin>  done
pgadmin> server stopped
error: Cannot build '/nix/store/s6qs2qh08czb150hqnbvk3i69cadvrdw-pgadmin-9.14.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/1m5jrb88rg57hq9dj42mb0d529kzls8s-pgadmin-9.14
         /nix/store/szqwd0h5096767xyv563rak3dx7mhpdb-pgadmin-9.14-dist
       Last 25 log lines:
       >     from pgadmin.tools.sqleditor.utils.query_history import QueryHistory
       >   File "/build/source/pip-build/pgadmin4/pgadmin/tools/sqleditor/__init__.py", line 75, in <module>
       >     from pgadmin.utils.driver.psycopg3.typecast import \
       >         register_binary_data_typecasters, register_binary_typecasters
       >   File "/build/source/pip-build/pgadmin4/pgadmin/utils/driver/psycopg3/__init__.py", line 28, in <module>
       >     from .connection import Connection
       >   File "/build/source/pip-build/pgadmin4/pgadmin/utils/driver/psycopg3/connection.py", line 35, in <module>
       >     from .cursor import DictCursor, AsyncDictCursor, AsyncDictServerCursor
       >   File "/build/source/pip-build/pgadmin4/pgadmin/utils/driver/psycopg3/cursor.py", line 25, in <module>
       >     configure_driver_encodings(encodings)
       >     ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
       >   File "/build/source/pip-build/pgadmin4/pgadmin/utils/driver/psycopg3/encoding.py", line 64, in configure_driver_encodings
       >     psycopg._encodings._py_codecs[key] = python_encoding
       >     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
       > TypeError: 'tuple' object does not support item assignment
       > stopping postgresql
       > waiting for server to shut down....2026-09-30 11:28:16.612 UTC [12295] LOG:  received fast shutdown request
       > 2026-09-30 11:28:16.613 UTC [12295] LOG:  aborting any active transactions
       > 2026-09-30 11:28:16.620 UTC [12295] LOG:  background worker "logical replication launcher" (PID 12304) exited with exit code 1
       > 2026-09-30 11:28:16.621 UTC [12299] LOG:  shutting down
       > 2026-09-30 11:28:16.622 UTC [12299] LOG:  checkpoint starting: shutdown immediate
       > 2026-09-30 11:28:17.157 UTC [12299] LOG:  checkpoint complete: wrote 952 buffers (5.8%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.104 s, sync=0.423 s, total=0.537 s; sync files=310, longest=0.006 s, average=0.002 s; distance=4374 kB, estimate=4374 kB; lsn=0/1BAB7D0, redo lsn=0/1BAB7D0
       > 2026-09-30 11:28:17.192 UTC [12295] LOG:  database system is shut down
       >  done
       > server stopped
       For full logs, run:
error: Cannot build '/nix/store/hvl2zi5sjndkpn11ac1gv73f890s945q-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
error: Cannot build '/nix/store/7s7y8djc3mc3prs01lk1zdpjf96l853g-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
error: Cannot build '/nix/store/nccr017w447fr8pz9ng124h021b2gbk3-pgadmin-9.14-fish-completions.drv'.
       Reason: 1 dependency failed.
error: Cannot build '/nix/store/6k0qljlhvkl9j0a51zkizywv22zmmmxl-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0z56d4y94pfg828vwdm170pvhdpbiyya-home-manager-generation
error: Cannot build '/nix/store/f0n8rd02gj5cic3kw8ha89802j6wniyc-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/l60jq4iz6ipn0mav75klsh84kgywyfq3-user-environment
```
