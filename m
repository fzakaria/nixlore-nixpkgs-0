From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] doc/release-notes: add release note for users-groups tmpfiles refactor
Date: Mon, 06 Oct 2025 20:53:45 +0000
Message-ID: <449251.patch.c87c529c2cd1@nixpkgs.nixlore.dev>
In-Reply-To: <449251@nixpkgs.nixlore.dev>
References: <449251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449251/commits/c87c529c2cd1b930c97044dd79a4ad8adacd76df
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a release note for the change that moved user home directory
creation to systemd-tmpfiles, resolving a race condition.
---
 nixos/doc/manual/release-notes/rl-2511.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 4d3c6172e758..a4fba469000a 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -400,3 +400,5 @@
 - The `open-webui` package's postgres support have been moved to optional dependencies to comply with upstream changes in 0.6.26.
 
 - `prl-tools` has been moved out of `linuxPackages` because Parallels Guest Tools become driverless since 26.1.0.
+
+- The creation of user home directories is now handled by `systemd-tmpfiles` for the perl based user management. This resolves a race condition where home directories could be created before the `/home` filesystem was mounted (see [#6481](https://github.com/NixOS/nixpkgs/issues/6481) for details).
