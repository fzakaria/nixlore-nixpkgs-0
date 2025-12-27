From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/openntpd: no reason to double-fork
Date: Sat, 27 Dec 2025 21:32:00 +0000
Message-ID: <474634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474634
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of double-forking and tracking pid files, let it run in the
foreground and log to stderr like all well-behaving daemons do.

Also:
 - create a default `/var/db/ntpd.drift` file if it is missing in order to silence a warning
 - drop `with lib;`
 - we don't need to pollute the global namespace by using
 `/etc/ntpd.conf` when we can simply pass the path to the daemon
 - use `servers` instead of `server` so we try all rather than just one
 when passed host names that resolve to multiple addresses such as those
 offered by pool.ntp.org

---
GitHub: https://github.com/NixOS/nixpkgs/pull/474634
base-commit: 5c2bc52fb9f8c264ed6c93bd20afa2ff5e763dce
