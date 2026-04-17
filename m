From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peergos: 1.22.0 -> 1.24.0
Date: Fri, 17 Apr 2026 09:43:30 +0000
Message-ID: <510838.patch.eb1864b09eac@nixpkgs.nixlore.dev>
In-Reply-To: <510838@nixpkgs.nixlore.dev>
References: <510838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510838/commits/eb1864b09eac0976fc15b2f6ef32fb6fd3df871e
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also switch to JDK 25, which is now required.

Release notes:
- https://github.com/Peergos/web-ui/releases/tag/v1.23.0
- https://github.com/Peergos/web-ui/releases/tag/v1.24.0

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/pe/peergos/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pe/peergos/package.nix b/pkgs/by-name/pe/peergos/package.nix
index 850192c2131b..bfdb217698fb 100644
--- a/pkgs/by-name/pe/peergos/package.nix
+++ b/pkgs/by-name/pe/peergos/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   ant,
-  jdk,
+  jdk25,
   openjdk8-bootstrap,
   jre,
   stripJavaArchivesHook,
@@ -14,13 +14,13 @@
 let
   tweetnacl = stdenv.mkDerivation {
     pname = "tweetnacl";
-    version = "0-unstable-2020-02-12";
+    version = "0-unstable-2025-11-06";
 
     src = fetchFromGitHub {
       owner = "ianopolous";
       repo = "tweetnacl-java";
-      rev = "6d1bde81ea63051750cda40422b62e478b85d2b0";
-      hash = "sha256-BDWzDpUBi4UuvxFwA9ton+RtHOzDcWql1ti+cdvhzks=";
+      rev = "0cf99e1921b79eb91bc4c27cc15a27e325dbdb75";
+      hash = "sha256-RyyC3/XhOhL7UxtPd2WODJgG6mPqkF/KDtvoa8PKWEM=";
     };
 
     postPatch = ''
@@ -41,18 +41,19 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "peergos";
-  version = "1.22.0";
+  version = "1.24.0";
+
   src = fetchFromGitHub {
     owner = "Peergos";
     repo = "web-ui";
     rev = "v${version}";
-    hash = "sha256-0/kLWX3IbVH5FnffIER/VK2PJpJXOyBECc1upvEcWHI=";
+    hash = "sha256-qZUYtiqEoYs7gal164Qnum83xgRq/wPXz7cLiuqM278=";
     fetchSubmodules = true;
   };
 
   nativeBuildInputs = [
     ant
-    jdk
+    jdk25
     stripJavaArchivesHook
     makeWrapper
   ];
