From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] python3Packages.cairocffi: pin to flit-core 3.x
Date: Tue, 17 Nov 2026 09:42:37 +0000
Message-ID: <589427.patch.a28e238ae53d@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/a28e238ae53de2d9b94b7ae10b5cf4d1f128d46d
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cairocffi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cairocffi/default.nix b/pkgs/development/python-modules/cairocffi/default.nix
index 833c8978a08f..7583070f3e0d 100644
--- a/pkgs/development/python-modules/cairocffi/default.nix
+++ b/pkgs/development/python-modules/cairocffi/default.nix
@@ -9,7 +9,7 @@
   pytestCheckHook,
   cairo,
   cffi,
-  flit-core,
+  flit-core_3,
   numpy,
   withXcffib ? false,
   xcffib,
@@ -38,9 +38,9 @@ buildPythonPackage rec {
     ./fix_test_scaled_font.patch
   ];
 
-  nativeBuildInputs = [ flit-core ];
+  build-system = [ flit-core_3 ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     cairo
     cffi
   ]
