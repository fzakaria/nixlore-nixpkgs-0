From: "SchweGELBin" <schwegelbin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matrix-conduit: default database backend to rocksdb on 27.05 or later
Date: Mon, 29 Dec 2025 15:15:19 +0000
Message-ID: <475068.patch.60fdea630903@nixpkgs.nixlore.dev>
In-Reply-To: <475068@nixpkgs.nixlore.dev>
References: <475068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475068/commits/60fdea63090308dbb0cb1e131c6ebc15abefa647
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 nixos/modules/services/matrix/conduit.nix         | 4 ++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index b5357101c7f4..fb39d8f4977f 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -25,6 +25,8 @@
   - Values other than booleans, ints, strings, paths or packages will be rejected.
   - `null` values now unset the value instead of producing an empty string.
 
+- `matrix-conduit` now uses rocksdb as the default database backend when `system.stateVersion` is set to `"27.05"` or later. A manual migration is necessary if you used sqlite as the backend before.
+
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/matrix/conduit.nix b/nixos/modules/services/matrix/conduit.nix
index 3d33980f6c9e..e6c345368474 100644
--- a/nixos/modules/services/matrix/conduit.nix
+++ b/nixos/modules/services/matrix/conduit.nix
@@ -106,8 +106,8 @@ in
               "sqlite"
               "rocksdb"
             ];
-            default = "sqlite";
-            example = "rocksdb";
+            default = if lib.versionAtLeast config.system.stateVersion "27.05" then "rocksdb" else "sqlite";
+            defaultText = lib.literalExpression ''if lib.versionAtLeast config.system.stateVersion "27.05" then "rocksdb" else "sqlite"'';
             description = ''
               The database backend for the service. Switching it on an existing
               instance will require manual migration of data.
