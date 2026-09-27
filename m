From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] postgresql18Packages.age: 1.7.0-rc0 -> 1.8.0-rc0
Date: Sun, 27 Sep 2026 20:34:20 +0000
Message-ID: <567634.patch.4768edc4f0a2@nixpkgs.nixlore.dev>
In-Reply-To: <567634@nixpkgs.nixlore.dev>
References: <567634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567634/commits/4768edc4f0a24a3bc9ef4f9918a6f5619540d4c1
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/servers/sql/postgresql/ext/age.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/age.nix b/pkgs/servers/sql/postgresql/ext/age.nix
index 95a5287c49e0..4faaf6b2e4cd 100644
--- a/pkgs/servers/sql/postgresql/ext/age.nix
+++ b/pkgs/servers/sql/postgresql/ext/age.nix
@@ -12,8 +12,8 @@
 let
   sources = {
     "18" = {
-      version = "1.7.0-rc0";
-      hash = "sha256-Hqjg62YLTLEa6wRA5S4MAIED7Hobtiih4E55cSzVTqE";
+      version = "1.8.0-rc0";
+      hash = "sha256-QtcH0lUWvey/URZm/cqh1TempMU2Vnerzu6SQg+yofA=";
     };
     "17" = {
       version = "1.7.0-rc0";
@@ -92,7 +92,7 @@ postgresqlBuildExtension (finalAttrs: {
     broken = !builtins.elem (lib.versions.major postgresql.version) (builtins.attrNames sources);
     description = "Graph database extension for PostgreSQL";
     homepage = "https://age.apache.org/";
-    changelog = "https://github.com/apache/age/raw/PG${lib.versions.major postgresql.version}/v${finalAttrs.version}/RELEASE";
+    changelog = "https://github.com/apache/age/raw/refs/tags/PG${lib.versions.major postgresql.version}/v${finalAttrs.version}/RELEASE";
     maintainers = with lib.maintainers; [ anish ];
     platforms = postgresql.meta.platforms;
     license = lib.licenses.asl20;
