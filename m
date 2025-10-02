From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.sigstore: migrate to writableTmpDirAsHomeHook
Date: Thu, 02 Oct 2025 07:34:47 +0000
Message-ID: <447934.patch.ddcc14f017ff@nixpkgs.nixlore.dev>
In-Reply-To: <447934@nixpkgs.nixlore.dev>
References: <447934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447934/commits/ddcc14f017ff51b8ad97ccaafe243a81898a9733
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sigstore/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/sigstore/default.nix b/pkgs/development/python-modules/sigstore/default.nix
index f45c9eaa1171..6c852835fac3 100644
--- a/pkgs/development/python-modules/sigstore/default.nix
+++ b/pkgs/development/python-modules/sigstore/default.nix
@@ -24,6 +24,7 @@
   rfc8785,
   pyasn1,
   platformdirs,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -71,12 +72,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pretend
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "sigstore" ];
 
   disabledTests = [
