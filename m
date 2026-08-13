From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.kaggle: add versionCheckHook
Date: Thu, 13 Aug 2026 10:43:48 +0000
Message-ID: <552239.patch.331ebf48d71d@nixpkgs.nixlore.dev>
In-Reply-To: <552239@nixpkgs.nixlore.dev>
References: <552239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552239/commits/331ebf48d71d7bad7d8f88fdefb721836810f700
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kaggle/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/kaggle/default.nix b/pkgs/development/python-modules/kaggle/default.nix
index 78017f8055a5..5c3b28753937 100644
--- a/pkgs/development/python-modules/kaggle/default.nix
+++ b/pkgs/development/python-modules/kaggle/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -22,6 +23,7 @@
 
   # tests
   pytestCheckHook,
+  versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
@@ -57,9 +59,14 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytestCheckHook
+    versionCheckHook
     # kaggle creates its config dir at import time; needs a writable HOME.
     writableTmpDirAsHomeHook
   ];
+  versionCheckKeepEnvironment = lib.optionals stdenv.hostPlatform.isDarwin [
+    # PermissionError: [Errno 1] Operation not permitted: '/var/empty/.kaggle'
+    "HOME"
+  ];
 
   # kaggle authenticates at import time; fake creds for the offline checks.
   env = {
