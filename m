From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python3Packages.caio: fix version in caio/version.py
Date: Wed, 17 Jun 2026 20:51:29 +0000
Message-ID: <532778.patch.c9cf11351817@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/c9cf1135181739a3d5bd10e9849d95f470fe5842
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/caio/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/caio/default.nix b/pkgs/development/python-modules/caio/default.nix
index 897dbf76fee8..dd6b035a8c9c 100644
--- a/pkgs/development/python-modules/caio/default.nix
+++ b/pkgs/development/python-modules/caio/default.nix
@@ -20,6 +20,13 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-IeyksrYpLMc9PJjpYeaOgLx26CeVMoR/3r2RX66ucDs=";
   };
 
+  postPatch = ''
+    substituteInPlace caio/version.py \
+      --replace-fail 'version_info = (0, 9, 25)' 'version_info = (${
+        lib.replaceString "." ", " finalAttrs.version
+      })'
+  '';
+
   build-system = [ setuptools ];
 
   nativeCheckInputs = [
