From: "ToBinio" <ToBinio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pgadmin4-desktopmode
Date: Thu, 01 Oct 2026 17:19:58 +0000
Message-ID: <569095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569095
X-GitHub-Login: ToBinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

* add `pgadmin4-desktopmode` to environment.systemPackages
* run nix build

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347808047

### Relevant log output
```console
starting postgresql
waiting for server to start....2026-10-01 17:17:10.830 UTC [12295] LOG:  starting PostgreSQL 18.6 on x86_64-pc-linux-gnu, compiled by clang version 21.1.8, 64-bit
2026-10-01 17:17:10.834 UTC [12295] LOG:  listening on Unix socket "/build/run/postgresql/.s.PGSQL.5432"
2026-10-01 17:17:10.843 UTC [12301] LOG:  database system was shut down at 2026-10-01 17:17:07 UTC
2026-10-01 17:17:10.854 UTC [12295] LOG:  database system is ready to accept connections
 done
server started
setting up postgresql
CREATE ROLE
CREATE DATABASE
'regression/test_config.json.in' -> 'regression/test_config.json'
/build/source/pip-build/pgadmin4/pgadmin/utils/crypto.py:19: CryptographyDeprecationWarning: CFB8 has been moved to cryptography.hazmat.decrepit.ciphers.modes.CFB8 and will be removed from cryptography.hazmat.primitives.ciphers.modes in 49.0.0.
  from cryptography.hazmat.primitives.ciphers.modes import CFB8
Traceback (most recent call last):
  File "/build/source/pip-build/pgadmin4/regression/runtests.py", line 65, in <module>
    from regression import test_setup
  File "/build/source/pip-build/pgadmin4/regression/__init__.py", line 10, in <module>
    import pgadmin.browser.server_groups.servers.roles.tests.utils as roles_utils
  File "/build/source/pip-build/pgadmin4/pgadmin/browser/server_groups/servers/__init__.py", line 26, in <module>
    from pgadmin.tools.sqleditor.utils.query_history import QueryHistory
  File "/build/source/pip-build/pgadmin4/pgadmin/tools/sqleditor/__init__.py", line 75, in <module>
    from pgadmin.utils.driver.psycopg3.typecast import \
        register_binary_data_typecasters, register_binary_typecasters
  File "/build/source/pip-build/pgadmin4/pgadmin/utils/driver/psycopg3/__init__.py", line 28, in <module>
    from .connection import Connection
  File "/build/source/pip-build/pgadmin4/pgadmin/utils/driver/psycopg3/connection.py", line 35, in <module>
    from .cursor import DictCursor, AsyncDictCursor, AsyncDictServerCursor
  File "/build/source/pip-build/pgadmin4/pgadmin/utils/driver/psycopg3/cursor.py", line 25, in <module>
    configure_driver_encodings(encodings)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
  File "/build/source/pip-build/pgadmin4/pgadmin/utils/driver/psycopg3/encoding.py", line 64, in configure_driver_encodings
    psycopg._encodings._py_codecs[key] = python_encoding
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
TypeError: 'tuple' object does not support item assignment
stopping postgresql
waiting for server to shut down....2026-10-01 17:17:12.531 UTC [12295] LOG:  received fast shutdown request
2026-10-01 17:17:12.534 UTC [12295] LOG:  aborting any active transactions
2026-10-01 17:17:12.535 UTC [12295] LOG:  background worker "logical replication launcher" (PID 12304) exited with exit code 1
2026-10-01 17:17:12.535 UTC [12299] LOG:  shutting down
2026-10-01 17:17:12.538 UTC [12299] LOG:  checkpoint starting: shutdown immediate
.2026-10-01 17:17:13.534 UTC [12299] LOG:  checkpoint complete: wrote 952 buffers (5.8%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.024 s, sync=0.951 s, total=0.999 s; sync files=310, longest=0.010 s, average=0.004 s; distance=4374 kB, estimate=4374 kB; lsn=0/1BAB7D0, redo lsn=0/1BAB7D0
2026-10-01 17:17:13.548 UTC [12295] LOG:  database system is shut down
 done
server stopped
error: Cannot build '/nix/store/3b37n3a146k132f7jbi6xxzhf0mdjxb2-pgadmin-9.14.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/q25j9hzdr1gnvjkxa2ach6girxv9ppns-pgadmin-9.14-dist
         /nix/store/rhswkbl0ll57hx82yi0akp184xx7iyxk-pgadmin-9.14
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
       > waiting for server to shut down....2026-10-01 17:17:12.531 UTC [12295] LOG:  received fast shutdown request
       > 2026-10-01 17:17:12.534 UTC [12295] LOG:  aborting any active transactions
       > 2026-10-01 17:17:12.535 UTC [12295] LOG:  background worker "logical replication launcher" (PID 12304) exited with exit code 1
       > 2026-10-01 17:17:12.535 UTC [12299] LOG:  shutting down
       > 2026-10-01 17:17:12.538 UTC [12299] LOG:  checkpoint starting: shutdown immediate
       > .2026-10-01 17:17:13.534 UTC [12299] LOG:  checkpoint complete: wrote 952 buffers (5.8%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.024 s, sync=0.951 s, total=0.999 s; sync files=310, longest=0.010 s, average=0.004 s; distance=4374 kB, estimate=4374 kB; lsn=0/1BAB7D0, redo lsn=0/1BAB7D0
       > 2026-10-01 17:17:13.548 UTC [12295] LOG:  database system is shut down
       >  done
       > server stopped
       For full logs, run:
         nix log /nix/store/3b37n3a146k132f7jbi6xxzhf0mdjxb2-pgadmin-9.14.drv
```
### Additional context

Based on what I can tell, this is because of the recent `psycopg` update to 3.3.5

Here are the upstream changes they made: https://github.com/pgadmin-org/pgadmin4/pull/10370/changes#diff-5a3977d812a112ec9dce0e90a33c3a7accb5a221f5947cc5f7668d51b88d992a

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.11 (Zokor), 26.11.20260928.7a0f122`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/s7cw0cq2w6qdqixcif23fsacbka4cv0j-source`

### Notify maintainers

@gador

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/569095
