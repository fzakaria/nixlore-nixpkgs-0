From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.keyboard: 0.13.5 -> 0.13.5-unstable-2023-01-31
Date: Tue, 03 Feb 2026 23:02:50 +0000
Message-ID: <486739.patch.2ecb74d7731f@nixpkgs.nixlore.dev>
In-Reply-To: <486739@nixpkgs.nixlore.dev>
References: <486739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486739/commits/2ecb74d7731f5cf47107475cce845f4c8c073e29
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/keyboard/default.nix          | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/keyboard/default.nix b/pkgs/development/python-modules/keyboard/default.nix
index 13df8fdb9e69..7d59269338c7 100644
--- a/pkgs/development/python-modules/keyboard/default.nix
+++ b/pkgs/development/python-modules/keyboard/default.nix
@@ -2,20 +2,25 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "keyboard";
-  version = "0.13.5";
-  format = "setuptools";
+  # the commit tagged v0.13.5 on github actually has version 0.13.4,
+  # and fetchPypi reports 404 error; very strange!
+  version = "0.13.5-unstable-2023-01-31";
 
   src = fetchFromGitHub {
     owner = "boppreh";
     repo = "keyboard";
-    rev = "v${version}";
-    hash = "sha256-U4GWhPp28azBE3Jn9xpLxudOKx0PjnYO77EM2HsJ9lM=";
+    rev = "d232de09bda50ecb5211ebcc59b85bc6da6aaa24";
+    hash = "sha256-Xk419Zvx9pDgMcaWZn52WD41cFaXXzJlvmPGxaWdR0k=";
   };
 
+  pyproject = true;
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "keyboard" ];
 
   # Specific OS tests are being run for other OS, like
@@ -26,6 +31,7 @@ buildPythonPackage rec {
   meta = {
     description = "Hook and simulate keyboard events on Windows and Linux";
     homepage = "https://github.com/boppreh/keyboard";
+    changelog = "https://github.com/boppreh/keyboard/releases";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ulysseszhan ];
     platforms = lib.platforms.linux;
