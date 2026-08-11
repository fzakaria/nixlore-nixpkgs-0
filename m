From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pykerberos: use finalAttrs
Date: Tue, 11 Aug 2026 22:00:05 +0000
Message-ID: <551642.patch.a8e168b0695b@nixpkgs.nixlore.dev>
In-Reply-To: <551642@nixpkgs.nixlore.dev>
References: <551642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551642/commits/a8e168b0695ba0e1960738aac6bf3b29dc434a97
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykerberos/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pykerberos/default.nix b/pkgs/development/python-modules/pykerberos/default.nix
index 8e18e73dddb7..c663e839fbd4 100644
--- a/pkgs/development/python-modules/pykerberos/default.nix
+++ b/pkgs/development/python-modules/pykerberos/default.nix
@@ -6,13 +6,13 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pykerberos";
   version = "1.2.4";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-nXAevY/FlsmdMVXVukWBO9WQjSbvg7oK3SUO22IqvtQ=";
   };
 
@@ -31,4 +31,4 @@ buildPythonPackage rec {
     description = "High-level interface to Kerberos";
     license = lib.licenses.asl20;
   };
-}
+})
