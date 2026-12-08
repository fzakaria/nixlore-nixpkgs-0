From: "Leoguy77" <Leoguy77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] teamspeak_server: 3.13.7 -> 3.13.9
Date: Tue, 08 Dec 2026 21:38:51 +0000
Message-ID: <599580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599580
X-GitHub-Login: Leoguy77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208213851.TvA2vYU-td0AMcviJd2AY83TCNGqT14HDfVXcdQsc80@z>

3.13.7 is from June 2022. The next two releases are both security fixes:

* **3.13.8** (2026-05-27) fixes CVE-2026-4390 (use-after-free via inconsistent connection state), CVE-2026-4391 (heap buffer overflow in ECC key parsing) and CVE-2026-4392 (assertion failure via crafted input). All three are reachable by remote attackers, and -4391/-4392 need no authentication.
* **3.13.9** (2026-11-09) is the follow-up for a variant of CVE-2026-4391 that the 3.13.8 fix did not cover.

The query ports (10011/10022) are commonly published so that tools like YaTQA can reach the server, which makes the unauthenticated half of that list directly relevant.

## The update script could not have bumped this package

Three independent failures, which is why it sat on 3.13.7:

1. It hardcoded `pkgs/applications/networking/instant-messengers/teamspeak/server.nix`. That path no longer exists since the package moved to `pkgs/by-name/te/`, so its `sed -i` and the second `update-source-version` both failed. It now asks the derivation where it lives via `meta.position`, like other packages do.
2. The version scrape was `pup "#server .linux .version"`, which returns `null` now: the downloads page has no `id="server"` element with version child nodes. It scrapes the tarball URLs the page links instead, which is the more direct source anyway (the page cannot advertise a version it does not host).
3. An empty scrape was passed straight to `update-source-version`. It is now a hard error.

## Testing

- The new script, run against upstream's 3.13.7 with its old hashes, produces 3.13.9 with both `sha256`s correct. Ran it to confirm.
- The result builds on `x86_64-linux` (`nix-build` succeeds).
- A second run reports `New version same as old version, nothing to do.`

The 32-bit hash is `sha256-cpjHyUzi7+/3SK9ndN50VVBE3s50I4ZO21QC7WKXoLo=`; I could not build `i686-linux` here, so that one is from `nix store prefetch-file` only.

## Note on the database

I verified separately that both 3.13.7 and 3.13.9 open a database written by 3.13.9 (schema 34), so this bump carries no migration risk — the schema version is written by the binary rather than by an `update_sqlite_*.sql` script, and neither tarball contains one above 33.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599580
base-commit: 1c076b3720b7ca036098766d54cd0ca075d88e87
