From: "Arne Keller" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.virtualenv: fix packaging dependency
Date: Thu, 12 Nov 2026 12:46:49 +0000
Message-ID: <587178.patch.075a909ed5d9@nixpkgs.nixlore.dev>
In-Reply-To: <587178@nixpkgs.nixlore.dev>
References: <587178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587178/commits/075a909ed5d99b0f12c538b62fe6849913879954
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/virtualenv/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
index 54c024f52ed4..f27df036ff31 100644
--- a/pkgs/development/python-modules/virtualenv/default.nix
+++ b/pkgs/development/python-modules/virtualenv/default.nix
@@ -8,12 +8,14 @@
   flaky,
   hatch-vcs,
   hatchling,
+  packaging,
   platformdirs,
   pytest-freezer,
   pytest-mock,
   pytestCheckHook,
   python-discovery,
   time-machine,
+  versionCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -41,6 +43,7 @@ buildPythonPackage rec {
   dependencies = [
     distlib
     filelock
+    packaging
     platformdirs
     python-discovery
   ];
@@ -49,6 +52,7 @@ buildPythonPackage rec {
     flaky
     pytest-mock
     pytestCheckHook
+    versionCheckHook
   ]
   ++ lib.optionals isPyPy [ pytest-freezer ]
   ++ lib.optionals (!isPyPy) [ time-machine ];
