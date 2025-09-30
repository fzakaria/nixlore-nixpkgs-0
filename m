From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynacl: 1.5.0 -> 1.6.0
Date: Tue, 30 Sep 2025 00:25:31 +0000
Message-ID: <447350.patch.a21fbd609e51@nixpkgs.nixlore.dev>
In-Reply-To: <447350@nixpkgs.nixlore.dev>
References: <447350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447350/commits/a21fbd609e514d3e56f877af7ac634d2ff934f9c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynacl/default.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pynacl/default.nix b/pkgs/development/python-modules/pynacl/default.nix
index 5f5b26a17acb..5893ced95385 100644
--- a/pkgs/development/python-modules/pynacl/default.nix
+++ b/pkgs/development/python-modules/pynacl/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "pynacl";
-  version = "1.5.0";
+  version = "1.6.0";
   outputs = [
     "out"
     "doc"
@@ -24,18 +24,10 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit version;
-    pname = "PyNaCl";
-    sha256 = "8ac7448f09ab85811607bdd21ec2464495ac8b7c66d146bf545b0f08fb9220ba";
+    pname = "pynacl";
+    hash = "sha256-yzber+bivOOyhuXR8+HCRuDM24gI3bRVC7J5Ly3ymPI=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      # sphinx 8 compat
-      url = "https://github.com/pyca/pynacl/commit/81943b3c61b9cc731ae0f2e87b7a91e42fbc8fa1.patch";
-      hash = "sha256-iO3pBqGW2zZE8lG8khpPjqJso9/rmFbdnwCcBs8iFeI=";
-    })
-  ];
-
   nativeBuildInputs = [ sphinxHook ];
 
   buildInputs = [ libsodium ];
