From: "jjtt" <3908945+jjtt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfv: nix-update-script version-regex
Date: Sat, 09 May 2026 17:55:54 +0000
Message-ID: <518453.patch.11125592bde7@nixpkgs.nixlore.dev>
In-Reply-To: <518453@nixpkgs.nixlore.dev>
References: <518453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518453/commits/11125592bde71f74678f988f22c26c0d24e59038
X-GitHub-Login: jjtt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guide nix-update-script to only react to real versions. (inspired by #518417)

Minor tidying up.
---
 pkgs/by-name/cf/cfv/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cf/cfv/package.nix b/pkgs/by-name/cf/cfv/package.nix
index 68d455265510..ad9c373cc5f9 100644
--- a/pkgs/by-name/cf/cfv/package.nix
+++ b/pkgs/by-name/cf/cfv/package.nix
@@ -2,7 +2,8 @@
   lib,
   fetchFromGitHub,
   python3,
-  pkgs,
+  nix-update-script,
+  cksfv,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -25,14 +26,23 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     runHook preCheck
     cd test
     ulimit -n 4096
-    python3 test.py
+    ${python3.interpreter} test.py
     runHook postCheck
   '';
 
   nativeCheckInputs = [
-    pkgs.cksfv
+    cksfv
   ];
 
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^v([0-9.]+)$"
+      ];
+    };
+  };
+
   meta = {
     description = "Utility to verify and create a wide range of checksums";
     homepage = "https://github.com/cfv-project/cfv";
