From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fop: use minimal jdk
Date: Sat, 17 Oct 2026 01:45:21 +0000
Message-ID: <575073.patch.c4d1359b9462@nixpkgs.nixlore.dev>
In-Reply-To: <575073@nixpkgs.nixlore.dev>
References: <575073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575073/commits/c4d1359b9462cd2cc0984d16ccf8ca7738937a0d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fop/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/fop/package.nix b/pkgs/by-name/fo/fop/package.nix
index 6f0767a25302..40ef92e2a45e 100644
--- a/pkgs/by-name/fo/fop/package.nix
+++ b/pkgs/by-name/fo/fop/package.nix
@@ -2,11 +2,23 @@
   lib,
   fetchurl,
   maven,
-  jre,
+  jdk_headless,
+  jre_minimal,
   makeWrapper,
   stripJavaArchivesHook,
 }:
-
+let
+  jre = jre_minimal.override {
+    modules = [
+      "java.base"
+      "java.desktop"
+      "java.xml"
+      "jdk.crypto.ec"
+      "jdk.xml.dom"
+    ];
+    jdk = jdk_headless;
+  };
+in
 maven.buildMavenPackage (finalAttrs: {
   pname = "fop";
   version = "2.11";
