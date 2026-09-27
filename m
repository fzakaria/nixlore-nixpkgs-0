From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] postgresqlPackages.age: use per-major sources table
Date: Sun, 27 Sep 2026 20:34:17 +0000
Message-ID: <567634.patch.a67f7c6eafd5@nixpkgs.nixlore.dev>
In-Reply-To: <567634@nixpkgs.nixlore.dev>
References: <567634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567634/commits/a67f7c6eafd50bbcfae34f1bfa53daf7a03300cb
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/servers/sql/postgresql/ext/age.nix | 47 ++++++++++++++++---------
 1 file changed, 30 insertions(+), 17 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/age.nix b/pkgs/servers/sql/postgresql/ext/age.nix
index cffa61c6c479..f5216383105d 100644
--- a/pkgs/servers/sql/postgresql/ext/age.nix
+++ b/pkgs/servers/sql/postgresql/ext/age.nix
@@ -10,31 +10,44 @@
 }:
 
 let
-  hashes = {
-    "18" = "sha256-Hqjg62YLTLEa6wRA5S4MAIED7Hobtiih4E55cSzVTqE";
-    "17" = "sha256-hAjhNj/benwZbbuxDl9RSjwWRai9CUozbEN6ecPKoFE=";
-    "16" = "sha256-iukdi2c3CukGvjuTojybFFAZBlAw8GEfzFPr2qJuwTA=";
-    "15" = "sha256-webZWgWZGnSoXwTpk816tjbtHV1UIlXkogpBDAEL4gM=";
-    "14" = "sha256-jZXhcYBubpjIJ8M5JHXKV5f6VK/2BkypH3P7nLxZz3E=";
+  sources = {
+    "18" = {
+      version = "1.7.0-rc0";
+      hash = "sha256-Hqjg62YLTLEa6wRA5S4MAIED7Hobtiih4E55cSzVTqE";
+    };
+    "17" = {
+      version = "1.7.0-rc0";
+      hash = "sha256-hAjhNj/benwZbbuxDl9RSjwWRai9CUozbEN6ecPKoFE=";
+    };
+    "16" = {
+      version = "1.6.0-rc0";
+      hash = "sha256-iukdi2c3CukGvjuTojybFFAZBlAw8GEfzFPr2qJuwTA=";
+    };
+    "15" = {
+      version = "1.5.0-rc0";
+      hash = "sha256-webZWgWZGnSoXwTpk816tjbtHV1UIlXkogpBDAEL4gM=";
+    };
+    "14" = {
+      version = "1.5.0-rc0";
+      hash = "sha256-jZXhcYBubpjIJ8M5JHXKV5f6VK/2BkypH3P7nLxZz3E=";
+    };
   };
+
+  source =
+    sources.${lib.versions.major postgresql.version} or {
+      version = "";
+      hash = throw "Source for Age is not available for ${postgresql.version}";
+    };
 in
 postgresqlBuildExtension (finalAttrs: {
   pname = "age";
-  version =
-    if lib.versionAtLeast postgresql.version "17" then
-      "1.7.0-rc0"
-    else if lib.versionAtLeast postgresql.version "16" then
-      "1.6.0-rc0"
-    else
-      "1.5.0-rc0";
+  inherit (source) version;
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "age";
     tag = "PG${lib.versions.major postgresql.version}/v${finalAttrs.version}";
-    hash =
-      hashes.${lib.versions.major postgresql.version}
-      or (throw "Source for Age is not available for ${postgresql.version}");
+    inherit (source) hash;
   };
 
   makeFlags = [
@@ -76,7 +89,7 @@ postgresqlBuildExtension (finalAttrs: {
   };
 
   meta = {
-    broken = !builtins.elem (lib.versions.major postgresql.version) (builtins.attrNames hashes);
+    broken = !builtins.elem (lib.versions.major postgresql.version) (builtins.attrNames sources);
     description = "Graph database extension for PostgreSQL";
     homepage = "https://age.apache.org/";
     changelog = "https://github.com/apache/age/raw/PG${lib.versions.major postgresql.version}/v${finalAttrs.version}/RELEASE";
