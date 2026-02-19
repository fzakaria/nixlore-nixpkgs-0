From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.plaid-python: migrate to finalAttrs
Date: Thu, 19 Feb 2026 17:38:21 +0000
Message-ID: <492188.patch.ae749866c243@nixpkgs.nixlore.dev>
In-Reply-To: <492188@nixpkgs.nixlore.dev>
References: <492188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492188/commits/ae749866c243a368dea5b9d34798737b2a897e15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plaid-python/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/plaid-python/default.nix b/pkgs/development/python-modules/plaid-python/default.nix
index b0878c4c3265..a017805efd5f 100644
--- a/pkgs/development/python-modules/plaid-python/default.nix
+++ b/pkgs/development/python-modules/plaid-python/default.nix
@@ -8,14 +8,14 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "plaid-python";
   version = "38.3.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "plaid_python";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-dNoJ1zZSd1IB4DM2U8eglnjK0c7Zh3vtUQb/EFegWEA=";
   };
 
@@ -38,4 +38,4 @@ buildPythonPackage rec {
     changelog = "https://github.com/plaid/plaid-python/blob/master/CHANGELOG.md";
     license = lib.licenses.mit;
   };
-}
+})
