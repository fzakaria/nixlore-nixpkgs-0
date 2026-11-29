From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u2c: init at 2.25
Date: Sun, 29 Nov 2026 20:23:15 +0000
Message-ID: <595085.r6104450600@nixpkgs.nixlore.dev>
In-Reply-To: <595085@nixpkgs.nixlore.dev>
References: <595085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595085#pullrequestreview-6104450600
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

ed has made changes to `u2c.py` without bumping the version, sometimes significant changes. I asked claude to make a list:

Changes to `u2c.py` that kept the same `S_VERSION`
How I got this: I listed every commit that touched the file with `git log --follow -- bin/u2c.py` (it was `bin/up2k.py` before 2023-05-07). For each commit I ran the update script's `sed` on that revision of the file and listed the commits where the result was the same as the previous revision's. `S_VERSION` first appeared in v1.3 (2023-03-07), so earlier commits aren't included. Diffstats are for `u2c.py` only. Bold is changes a user would likely notice

| `S_VERSION` | Date | Commit | Change | +/- |
|---|---|---|---|---|
| 1.4 | 2023-03-09 | 9001/copyparty@bf04e7c089 | docs | 1/1 |
| 1.4 | 2023-03-11 | 9001/copyparty@ae463518f6 | send upload stats to server, fix py2.6 support | 28/10 |
| 1.5 | 2023-03-23 | 9001/copyparty@4cbffec0ec | show more errors, drop `--ws` | 5/7 |
| 1.6 | 2023-04-26 | 9001/copyparty@d11e02da49 | avoid DNS lookups while uploading | 31/1 |
| 1.6 | 2023-04-26 | 9001/copyparty@673b4f7e23 | symlink lastmod option | 1/1 |
| 1.8 | 2023-05-07 | 9001/copyparty@572aa4b26c, 9001/copyparty@4295923b76 | rename `up2k.py` → `u2c.py` | 2/2 |
| 1.10 | 2023-08-25 | 9001/copyparty@14497b2425 | docs | 2/2 |
| 1.10 | 2023-10-06 | 9001/copyparty@fcc3336760 | minor tweak (in copyparty v1.9.8 release commit) | 1/1 |
| 1.11 | 2023-11-11 | 9001/copyparty@b9997d677d | **give up on files with bitflips** | 15/4 |
| 1.11 | 2023-11-11 | 9001/copyparty@c6744dc483 | configurable retry delay | 7/1 |
| 1.11 | 2023-11-30 | 9001/copyparty@8c52b88767 | linter cleanup | 6/5 |
| 1.11 | 2023-12-08 | 9001/copyparty@2077dca66f | heed request size limit when deleting from server | 17/6 |
| 1.12 | 2024-01-10 | 9001/copyparty@86419b8f47 | minor tweaks/safeguards | 3/4 |
| 2.1 | 2024-10-13 | 9001/copyparty@cf1b756206 | option to list chunk hashes | 11/1 |
| 2.1 | 2024-10-13 | 9001/copyparty@53ffd245dd | fix progress display for resumed uploads | 12/7 |
| 2.2 | 2024-10-15 | 9001/copyparty@65a2b6a223 | **fix excessive FDs** | 27/3 |
| 2.2 | 2024-10-15 | 9001/copyparty@a2e037d6af | **fix chunksize calculation** | 1/1 |
| 2.2 | 2024-10-15 | 9001/copyparty@cba1878bb2 | don't get stuck on fifos | 5/1 |
| 2.5 | 2024-11-02 | 9001/copyparty@119e88d87b | bubble filesystem errors to client | 4/1 |
| 2.6 | 2024-11-23 | 9001/copyparty@b10843d051 | cosmetic ETA tweaks | 2/0 |
| 2.6 | 2024-12-02 | 9001/copyparty@1a1d731043 | misc cleanup | 5/3 |
| 2.7 | 2024-12-19 | 9001/copyparty@946a8c5baa | fix window title | 1/1 |
| 2.10 | 2025-05-18 | 9001/copyparty@261236e302 | handle odd `st_mtime` on win64 fat16 | 1/1 |
| 2.11 | 2025-07-31 | 9001/copyparty@9c19753546 | fix unicode file args on py2.7 | 3/1 |
| 2.11 | 2025-08-03 | 9001/copyparty@7d3a5c1e97 | `black` reformat | 1/1 |
| 2.17 | 2025-12-30 | 9001/copyparty@120fdfb257 | **basic-auth support (`--ba`)** | 14/7 |
| 2.22 | 2026-07-26 | 9001/copyparty@e49f6cca17 | `from __future__ import division` | 1/1 |
| 2.22 | 2026-07-26 | 9001/copyparty@0f2040c383 | chunk-count ceil via integer math | 2/2 |
| 2.22 | 2026-08-15 | 9001/copyparty@47297475bf | **password from `$U2C_PW`** | 4/1 |

So the `version` attr should not just be the same as `S_VERSION`.

The fix is simple, just add `-unstable-YYYY-MM-DD` to the `version` attr.

I consider this a blocking issue, the rest of the changes I suggested are not.
