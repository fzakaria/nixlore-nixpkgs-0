From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.into-dbus-python: 0.8.2 -> 0.8.4
Date: Mon, 09 Nov 2026 02:13:48 +0000
Message-ID: <585224.patch.97ea166cf9a6@nixpkgs.nixlore.dev>
In-Reply-To: <585224@nixpkgs.nixlore.dev>
References: <585224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585224/commits/97ea166cf9a6f42fb0dc714d9b9d45bac12552bc
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/stratis-storage/into-dbus-python/compare/v0.8.2...v0.8.4
---
 .../python-modules/into-dbus-python/default.nix     | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/into-dbus-python/default.nix b/pkgs/development/python-modules/into-dbus-python/default.nix
index f64397577875..077ce524984a 100644
--- a/pkgs/development/python-modules/into-dbus-python/default.nix
+++ b/pkgs/development/python-modules/into-dbus-python/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   dbus-signature-pyparsing,
   dbus-python,
   pytestCheckHook,
@@ -11,17 +12,21 @@
 
 buildPythonPackage rec {
   pname = "into-dbus-python";
-  version = "0.8.2";
-  format = "setuptools";
+  version = "0.8.4";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stratis-storage";
     repo = "into-dbus-python";
     rev = "v${version}";
-    hash = "sha256-Ld/DyhVaDiWUXgqmvSmEHqFW2dcoRNM0O4X5DXE3UtM=";
+    hash = "sha256-9sCJM/nQOxZ+0096iCmIzui0jcDNKT9pFfNlRun25HU=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     dbus-signature-pyparsing
     dbus-python
   ];
