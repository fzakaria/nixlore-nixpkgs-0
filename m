From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.tsid: make standalone optional
Date: Sat, 01 Nov 2025 13:27:11 +0000
Message-ID: <457543.patch.f585895ab90a@nixpkgs.nixlore.dev>
In-Reply-To: <457543@nixpkgs.nixlore.dev>
References: <457543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457543/commits/f585895ab90a403c367e5d1ff1b96fca76145399
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tsid/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tsid/default.nix b/pkgs/development/python-modules/tsid/default.nix
index 3894c80d2854..7fbf21fba188 100644
--- a/pkgs/development/python-modules/tsid/default.nix
+++ b/pkgs/development/python-modules/tsid/default.nix
@@ -8,6 +8,8 @@
 
   pinocchio,
   python,
+
+  buildStandalone ? true,
 }:
 toPythonModule (
   tsid.overrideAttrs (super: {
@@ -15,7 +17,7 @@ toPythonModule (
 
     cmakeFlags = super.cmakeFlags ++ [
       (lib.cmakeBool "BUILD_PYTHON_INTERFACE" true)
-      (lib.cmakeBool "BUILD_STANDALONE_PYTHON_INTERFACE" true)
+      (lib.cmakeBool "BUILD_STANDALONE_PYTHON_INTERFACE" buildStandalone)
     ];
 
     # those are used by CMake at configure/build time
@@ -23,10 +25,11 @@ toPythonModule (
       python
     ];
 
-    propagatedBuildInputs = super.propagatedBuildInputs ++ [
+    propagatedBuildInputs = [
       pinocchio
-      tsid
-    ];
+    ]
+    ++ super.propagatedBuildInputs
+    ++ lib.optional buildStandalone tsid;
 
     nativeCheckInputs = [
       pythonImportsCheckHook
