From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresqlPackages.pgvectorscale: mark as broken on pg19
Date: Tue, 27 Oct 2026 06:44:07 +0000
Message-ID: <579560.patch.2898d15c1b45@nixpkgs.nixlore.dev>
In-Reply-To: <579560@nixpkgs.nixlore.dev>
References: <579560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579560/commits/2898d15c1b451fea2eef3bcfb8ff36a0d362e69c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmark broken on postgres 13 since that version is no longer available
in nixpkgs.

(cherry picked from commit bcbcabb086e28231af71fd058aac2a55c183b8b7)
---
 pkgs/servers/sql/postgresql/ext/pgvectorscale/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgvectorscale/package.nix b/pkgs/servers/sql/postgresql/ext/pgvectorscale/package.nix
index 5bcfff51b90d..a97710a47a9c 100644
--- a/pkgs/servers/sql/postgresql/ext/pgvectorscale/package.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgvectorscale/package.nix
@@ -65,8 +65,12 @@ buildPgrxExtension (finalAttrs: {
   };
 
   meta = {
-    # Upstream removed support for PostgreSQL 13 on 0.9.0: https://github.com/timescale/pgvectorscale/releases/tag/0.9.0
-    broken = lib.versionOlder postgresql.version "14";
+    # PostgreSQL 19 is not yet supported
+    # See https://github.com/timescale/pgvectorscale/issues/281
+    # Check after next package update.
+    broken =
+      lib.warnIf (finalAttrs.version != "0.9.1") "Is postgresql19Packages.pgvectorscale still broken?"
+        (lib.versionAtLeast postgresql.version "19");
     homepage = "https://github.com/timescale/pgvectorscale";
     maintainers = [
       lib.maintainers.leona
