From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresqlPackages.citus: 13.0.3 -> 14.2.0
Date: Sun, 27 Sep 2026 20:10:12 +0000
Message-ID: <567619.patch.0029d87979c1@nixpkgs.nixlore.dev>
In-Reply-To: <567619@nixpkgs.nixlore.dev>
References: <567619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567619/commits/0029d87979c15eee774ef648130381e8f9e80710
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/servers/sql/postgresql/ext/citus.nix | 60 +++++++++++++----------
 1 file changed, 35 insertions(+), 25 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
index 0eb7b7cb9634..0dcc15df71c1 100644
--- a/pkgs/servers/sql/postgresql/ext/citus.nix
+++ b/pkgs/servers/sql/postgresql/ext/citus.nix
@@ -1,7 +1,6 @@
 {
   curl,
   fetchFromGitHub,
-  fetchpatch,
   lib,
   lz4,
   postgresql,
@@ -9,32 +8,53 @@
   postgresqlTestExtension,
 }:
 
+let
+  # "Our soft policy for Postgres version compatibility is to support Citus'
+  # latest release with Postgres' 3 latest releases."
+  # https://www.citusdata.com/updates/v12-0/#deprecated_features
+  sources = {
+    "18" = {
+      version = "14.2.0";
+      hash = "sha256-iJb+aUcTeN9BLil72/KG8jObU79Cmyl49UDz7iCUAMk=";
+    };
+    "17" = {
+      version = "14.2.0";
+      hash = "sha256-iJb+aUcTeN9BLil72/KG8jObU79Cmyl49UDz7iCUAMk=";
+    };
+    "16" = {
+      version = "14.2.0";
+      hash = "sha256-iJb+aUcTeN9BLil72/KG8jObU79Cmyl49UDz7iCUAMk=";
+    };
+    "15" = {
+      version = "13.4.0";
+      hash = "sha256-o3RFtOlkBvgFFfT1+BlTD6XbAOiSzBPaMi6/m8i7+9k=";
+    };
+  };
+
+  source =
+    sources.${lib.versions.major postgresql.version} or {
+      version = "";
+      hash = throw "Source for citus is not available for ${postgresql.version}";
+    };
+in
 postgresqlBuildExtension (finalAttrs: {
   pname = "citus";
-  version = "13.0.3";
+  inherit (source) version;
 
   src = fetchFromGitHub {
     owner = "citusdata";
     repo = "citus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tQ2YkMUeziz+dhfXtfuK0x8PWH3vfoJiVbE+YvQ/Gzc=";
+    inherit (source) hash;
   };
 
-  patches = [
-    # Even though this commit is on main since Sep 2023, it hasn't made its way to the release-13.0 branch, yet.
-    # https://github.com/citusdata/citus/pull/7221
-    # Fixes build for PG 16 + 17 on darwin
-    (fetchpatch {
-      url = "https://github.com/citusdata/citus/commit/0f28a69f12418d211ffba5f7ddd222fd0c47daeb.patch";
-      hash = "sha256-8JAM+PUswzbdlAZUpRApgO0eBsMbUHFdFGsdATsG88I=";
-    })
-  ];
-
   buildInputs = [
     curl
     lz4
   ];
 
+  enableUpdateScript = false;
+
   passthru.tests.extension = postgresqlTestExtension {
     inherit (finalAttrs) finalPackage;
     postgresqlExtraSettings = ''
@@ -63,20 +83,10 @@ postgresqlBuildExtension (finalAttrs: {
   };
 
   meta = {
-    # "Our soft policy for Postgres version compatibility is to support Citus'
-    # latest release with Postgres' 3 latest releases."
-    # https://www.citusdata.com/updates/v12-0/#deprecated_features
-    broken =
-      lib.versionOlder postgresql.version "15"
-      ||
-        # PostgreSQL 18 support issue upstream: https://github.com/citusdata/citus/issues/7978
-        # Check after next package update.
-        lib.warnIf (finalAttrs.version != "13.0.3") "Is postgresql18Packages.citus still broken?" (
-          lib.versionAtLeast postgresql.version "18"
-        );
+    broken = !builtins.elem (lib.versions.major postgresql.version) (builtins.attrNames sources);
     description = "Distributed PostgreSQL as an extension";
     homepage = "https://www.citusdata.com/";
-    changelog = "https://github.com/citusdata/citus/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/citusdata/citus/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ anish ];
     inherit (postgresql.meta) platforms;
