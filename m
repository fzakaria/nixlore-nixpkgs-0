From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lasuite-meet: 1.22.0 -> 1.24.0
Date: Tue, 04 Aug 2026 15:12:35 +0000
Message-ID: <549178.patch.252e14297896@nixpkgs.nixlore.dev>
In-Reply-To: <549178@nixpkgs.nixlore.dev>
References: <549178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549178/commits/252e142978967103f0e9484deebe88b8e4c370fa
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:

- https://github.com/suitenumerique/meet/releases/tag/v1.24.0
- https://github.com/suitenumerique/meet/releases/tag/v1.23.0
---
 pkgs/by-name/la/lasuite-meet/frontend.nix | 18 +-----------------
 pkgs/by-name/la/lasuite-meet/mail.nix     |  2 +-
 pkgs/by-name/la/lasuite-meet/package.nix  |  4 ++--
 3 files changed, 4 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/la/lasuite-meet/frontend.nix b/pkgs/by-name/la/lasuite-meet/frontend.nix
index 4afde016f643..e671a3e2ec13 100644
--- a/pkgs/by-name/la/lasuite-meet/frontend.nix
+++ b/pkgs/by-name/la/lasuite-meet/frontend.nix
@@ -3,37 +3,21 @@
   version,
   meta,
   fetchNpmDeps,
-  fetchpatch,
   buildNpmPackage,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "lasuite-meet-frontend";
   inherit src version;
 
-  patches = [
-    # backport build fix
-    # FIXME: remove in next release
-    (fetchpatch {
-      url = "https://github.com/suitenumerique/meet/commit/df1495c97bc913866169ee8875a9a3169fcfc87e.diff";
-      stripLen = 2;
-      includes = [
-        "package.json"
-        "package-lock.json"
-      ];
-      hash = "sha256-1A26T6LtFlOiJNVGD/fZs562feoQXY37A2ecUfvDGpk=";
-    })
-  ];
-
   sourceRoot = "${finalAttrs.src.name}/src/frontend";
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs)
       version
       src
-      patches
       sourceRoot
       ;
-    hash = "sha256-uiD5pcpmka43uraMFo7lRuQFx/4aq1BEhQvyCAzo8fg=";
+    hash = "sha256-WHYBcf2+cfWSJ8JdQPBN0VHQGW1QQcMXxiIcWDOI9RU=";
   };
   npmBuildScript = "build";
 
diff --git a/pkgs/by-name/la/lasuite-meet/mail.nix b/pkgs/by-name/la/lasuite-meet/mail.nix
index 9cdc0bbc74e3..c49354edd598 100644
--- a/pkgs/by-name/la/lasuite-meet/mail.nix
+++ b/pkgs/by-name/la/lasuite-meet/mail.nix
@@ -22,7 +22,7 @@ buildNpmPackage (finalAttrs: {
     pname = "${finalAttrs.pname}-npm-deps";
     inherit version src;
     inherit (finalAttrs) sourceRoot;
-    hash = "sha256-EPVkSzhecDZpvz+uOW0GZnmWl9KfE3UpkTCnhVnJ7dg=";
+    hash = "sha256-Z3j0Ge5ctFGnqZjCwZAkl0nMvYg/oHf8Q1nqOAI1jsM=";
   };
   npmBuildScript = "build";
 
diff --git a/pkgs/by-name/la/lasuite-meet/package.nix b/pkgs/by-name/la/lasuite-meet/package.nix
index efb0ab1e6b5e..8de927dd055e 100644
--- a/pkgs/by-name/la/lasuite-meet/package.nix
+++ b/pkgs/by-name/la/lasuite-meet/package.nix
@@ -6,13 +6,13 @@
   python3,
 }:
 let
-  version = "1.22.0";
+  version = "1.24.0";
 
   src = fetchFromGitHub {
     owner = "suitenumerique";
     repo = "meet";
     tag = "v${version}";
-    hash = "sha256-w2Lw5K62Iaqzqa/ckxK36o5ZHFLXUpHnGGGl5PYGjaI=";
+    hash = "sha256-bRBy53bCelR//KYS/oxNfc3Q8rL/5eHtVuGSP2y0b4M=";
   };
 
   meta = {
