From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/26] python3Packages.pyparsebluray: use finalAttrs
Date: Mon, 05 Jan 2026 12:39:12 +0000
Message-ID: <477139.patch.40af2379bd03@nixpkgs.nixlore.dev>
In-Reply-To: <477139@nixpkgs.nixlore.dev>
References: <477139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477139/commits/40af2379bd039ca2242cc874888a14c2188cb499
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyparsebluray/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyparsebluray/default.nix b/pkgs/development/python-modules/pyparsebluray/default.nix
index 100e5d651ba1..024be33d2cd3 100644
--- a/pkgs/development/python-modules/pyparsebluray/default.nix
+++ b/pkgs/development/python-modules/pyparsebluray/default.nix
@@ -5,7 +5,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyparsebluray";
   version = "0.1.4";
   pyproject = true;
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Ichunjo";
     repo = "pyparsebluray";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-9G+pf4kZnj5ZkJj8qmymqdxCRVUTfGy3m9iF5BjiCxM=";
   };
 
@@ -27,4 +27,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ambroisie ];
   };
-}
+})
