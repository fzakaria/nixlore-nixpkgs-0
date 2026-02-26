From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycep-parser: fix build failure
Date: Thu, 26 Feb 2026 23:55:26 +0000
Message-ID: <494518.c3969923505@nixpkgs.nixlore.dev>
In-Reply-To: <494518@nixpkgs.nixlore.dev>
References: <494518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494518#issuecomment-3969923505
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `checkov` failure comes from psycopg, see https://github.com/NixOS/nixpkgs/pull/494510.

```
       > XFAIL tests/types/test_string.py::test_quote_percent
       > FAILED tests/pool/test_pool_async.py::test_stats_connect[asyncio] - assert 5 == 3
       > FAILED tests/pool/test_pool.py::test_stats_connect - assert 5 == 3
       > = 2 failed, 5231 passed, 225 skipped, 591 deselected, 37 xfailed in 140.03s (0:02:20) =
       > stopping postgresql
       > waiting for server to shut down....2026-02-26 23:52:35.934 UTC [455] LOG:  received fast shutdown request
       > 2026-02-26 23:52:35.934 UTC [455] LOG:  aborting any active transactions
       > 2026-02-26 23:52:35.936 UTC [455] LOG:  background worker "logical replication launcher" (PID 461) exited with exit code 1
       > 2026-02-26 23:52:35.936 UTC [456] LOG:  shutting down
       > 2026-02-26 23:52:35.936 UTC [456] LOG:  checkpoint starting: shutdown immediate
       > 2026-02-26 23:52:35.961 UTC [456] LOG:  checkpoint complete: wrote 3057 buffers (18.7%); 0 WAL file(s) added, 0 removed, 10 recycled; write=0.011 s, sync=0.008 s, total=0.025 s; sync files=2641, longest=0.001 s, average=0.001 s; distance=164726 kB, estimate=164726 kB; lsn=0/B5CA348, redo lsn=0/B5CA348
       > 2026-02-26 23:52:35.972 UTC [455] LOG:  database system is shut down
       >  done
       > server stopped
       For full logs, run:
         nix log /nix/store/5jz4bnqfqgmysvjd3amnv826gx9ycxp5-python3.13-psycopg-3.3.3.drv
error: Cannot build '/nix/store/k2lyiwq1sark2q3w2bl80d9li9yd2m3d-python3.13-pytest-postgresql-7.0.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/i1k05sfz19mwmxcl8z5xbnlyq0jlf1dv-python3.13-pytest-postgresql-7.0.2-dist
         /nix/store/x4pg1i1yazyqp74gk0vh3p35b5ckra7p-python3.13-pytest-postgresql-7.0.2
error: Cannot build '/nix/store/0ywqdp247357yqgs6iwa87mw5lzzrm7l-python3.13-sqlframe-3.46.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/81lm6r097anrxvdc57l7ymkp0cyqrmj5-python3.13-sqlframe-3.46.2-dist
         /nix/store/hyfnvcsn4yib947vinvhh6g8r1vpk74a-python3.13-sqlframe-3.46.2
error: Cannot build '/nix/store/27hfcr2n7v3qd6xyabvxcaydmk0rdyi3-python3.13-narwhals-2.16.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8dla45ya1f5dc0licxc8akaf9ln6814j-python3.13-narwhals-2.16.0
         /nix/store/w3k4xf3bzyshc3dfnb9ks3jv3gg890vj-python3.13-narwhals-2.16.0-dist
error: Cannot build '/nix/store/bfimmk2yaxvrzr1x2c1f2m7ra6l9ym33-python3.13-plotly-6.5.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6c4jpbv69f23xvqkiyzmygiilsywigy5-python3.13-plotly-6.5.2-dist
         /nix/store/rkbv6gwplfb48ja5vzpn51wsjg6nggqy-python3.13-plotly-6.5.2
error: Cannot build '/nix/store/17sjhi8x2hhks1m85g9m8959h7n1rick-python3.13-igraph-1.0.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/b324by3zyvxsgf8xmrpbwf5y1nlhw7z5-python3.13-igraph-1.0.0-dist
         /nix/store/bs485cwh7sda442ls0h2lnglpw2x4gvb-python3.13-igraph-1.0.0
error: Cannot build '/nix/store/z24smb9cafhir1gm6jir0bxgfajqh1zr-checkov-3.2.504.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1abxfm6dszza3fp995xdy1lp887csl41-checkov-3.2.504-dist
         /nix/store/8jzaa072ldhvqx4kmqz2bhg0pdk9vnqv-checkov-3.2.504
error: Cannot build '/nix/store/xmb41dwl1854dmhrwk24hpma9615hn5b-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/kmdaiy8nsv4rksih9kglbgn6lgqddp3q-review-shell
```
