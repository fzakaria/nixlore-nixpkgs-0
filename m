From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orioledb: 1.10-beta19 -> 1.10.1
Date: Tue, 03 Nov 2026 08:08:08 +0000
Message-ID: <582581.patch.94959203287e@nixpkgs.nixlore.dev>
In-Reply-To: <582581@nixpkgs.nixlore.dev>
References: <582581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582581/commits/94959203287efdb9e206e24d7b5be2743644cfcc
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/orioledb/orioledb/releases/tag/v1.10.1
---
 pkgs/by-name/or/orioledb/extension.nix | 7 +++----
 pkgs/by-name/or/orioledb/package.nix   | 6 +++---
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/or/orioledb/extension.nix b/pkgs/by-name/or/orioledb/extension.nix
index fb07694e6dac..48b01caa9e17 100644
--- a/pkgs/by-name/or/orioledb/extension.nix
+++ b/pkgs/by-name/or/orioledb/extension.nix
@@ -10,14 +10,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "orioledb";
-  # SQL extension version is 1.10, official version is beta19
-  version = "1.10-beta19";
+  version = "1.10.1";
 
   src = fetchFromGitHub {
     owner = "orioledb";
     repo = "orioledb";
-    tag = "beta19";
-    hash = "sha256-nLb3UHf2X+BFf5pXvUKW4LsSEtzmGy97Qw8rEkgewso=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EjP4ak8b6EQzpObAOTm8+zSyIihk+mjg8yZVDoEZTms=";
   };
 
   buildInputs = postgresql.buildInputs ++ [
diff --git a/pkgs/by-name/or/orioledb/package.nix b/pkgs/by-name/or/orioledb/package.nix
index d2e2fc1dea3a..c40757b81c03 100644
--- a/pkgs/by-name/or/orioledb/package.nix
+++ b/pkgs/by-name/or/orioledb/package.nix
@@ -8,13 +8,13 @@ let
   orioledb-postgres = postgresql_18.overrideAttrs (
     finalAttrs: oldAttrs: {
       pname = "orioledb-postgres";
-      version = "18.3";
+      version = "18.4";
 
       src = fetchFromGitHub {
         owner = "orioledb";
         repo = "postgres";
-        tag = "patches18_3";
-        hash = "sha256-XzUVkPSVt6DTMrEWV80KLYoMuNdVVtZvg8Iqq1RSlAs=";
+        tag = "patches18_4";
+        hash = "sha256-DxzlAh1zpLjqeDshdArUgRIUoenG9xxXVfmww13QQqk=";
       };
 
       # Configure extracts the patch version from the git tag. This
