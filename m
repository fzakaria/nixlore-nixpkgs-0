From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.misoc: Actually run tests.
Date: Sat, 27 Sep 2025 12:57:57 +0000
Message-ID: <446634.patch.0a130740a285@nixpkgs.nixlore.dev>
In-Reply-To: <446634@nixpkgs.nixlore.dev>
References: <446634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446634/commits/0a130740a285d2185161221019bbe3753fdc7c4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/misoc/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/misoc/default.nix b/pkgs/development/python-modules/misoc/default.nix
index 1bb8b11a67fd..6696e1d726ab 100644
--- a/pkgs/development/python-modules/misoc/default.nix
+++ b/pkgs/development/python-modules/misoc/default.nix
@@ -10,6 +10,7 @@
   migen,
 
   # tests
+  unittestCheckHook,
   numpy,
 }:
 
@@ -32,7 +33,10 @@ buildPythonPackage {
     migen
   ];
 
-  nativeCheckInputs = [ numpy ];
+  nativeCheckInputs = [
+    unittestCheckHook
+    numpy
+  ];
 
   pythonImportsCheck = [ "misoc" ];
 
