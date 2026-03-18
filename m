From: "MaxWolf-01" <MaxWolf-01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_pihole-ftl-setup:_lists_fail_to_add_=E2=80=94_type_sent_in_?= =?utf-8?q?JSON_body_instead_of_query_parameter?=
Date: Wed, 18 Mar 2026 00:11:19 +0000
Message-ID: <500852.c4078799809@nixpkgs.nixlore.dev>
In-Reply-To: <500852@nixpkgs.nixlore.dev>
References: <500852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500852#issuecomment-4078799809
X-GitHub-Login: MaxWolf-01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Additional bug: pihole / pihole-ftl version mismatch causes broken gravity database

The `pihole` package is version **6.1.4** while `pihole-ftl` is **6.4.1**. This causes a schema mismatch:

- `pihole -g` (v6.1.4) creates gravity.db with old-style view names: `vw_whitelist`, `vw_blacklist`, `vw_regex_whitelist`, `vw_regex_blacklist`
- `pihole-FTL` (v6.4.1) expects new-style names: `vw_allowlist`, `vw_denylist`, `vw_regex_allowlist`, `vw_regex_denylist`

Verified against upstream: current pi-hole master's `gravity.db.sql` uses the new names.

Result: FTL starts but can't query the gravity database:
```
ERROR: SQLite3: no such table: vw_allowlist in "SELECT id from vw_allowlist WHERE domain = ? AND group_id IN (0);" (1)
ERROR: gravityDB_open("SELECT(... vw_allowlist ...)") - SQL error prepare: SQL logic error
```

Blocking doesn't work at all even though gravity has 189k domains loaded.

The fix is to update the `pihole` package to match `pihole-ftl`, or at least to a version that creates the new-style view names.
