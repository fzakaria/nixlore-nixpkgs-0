From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Podman 6.0: BoltDB removal and SQLite migration plan
Date: Thu, 12 Feb 2026 08:23:39 +0000
Message-ID: <489717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489717
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Podman 6.0 (expected Spring 2026) will remove BoltDB support entirely. Users with databases created before Podman 5.0 are currently on BoltDB and see a deprecation warning since 5.6/5.7.

Upstream timeline:
- 5.0: BoltDB deprecated, new installs default to SQLite
- 5.7.x (current in nixpkgs): WARN-level deprecation notice
- 5.8: podman system migrate --migrate-db for lossless BoltDB-to-SQLite migration
- 6.0: BoltDB support removed

Action items for nixpkgs:
- Package Podman 5.8 when available (required migration step before 6.0)
- Add NixOS release note about podman system migrate --migrate-db
- Consider NixOS module activation warning for leftover BoltDB databases
- Ensure upgrade path doesn't skip 5.8 when jumping to 6.0

cc @NixOS/podman

---
GitHub: https://github.com/NixOS/nixpkgs/issues/489717
