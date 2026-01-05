From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] python3Packages.reflink-copy: use finalAttrs
Date: Mon, 05 Jan 2026 12:39:16 +0000
Message-ID: <477139.patch.a8f140d12e1f@nixpkgs.nixlore.dev>
In-Reply-To: <477139@nixpkgs.nixlore.dev>
References: <477139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477139/commits/a8f140d12e1f25ef20d92725f54431cdcfd35b4f
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reflink-copy/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/reflink-copy/default.nix b/pkgs/development/python-modules/reflink-copy/default.nix
index 9cc908b73f49..714b19bac5cd 100644
--- a/pkgs/development/python-modules/reflink-copy/default.nix
+++ b/pkgs/development/python-modules/reflink-copy/default.nix
@@ -6,7 +6,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "reflink-copy";
   version = "0.3.3";
   pyproject = true;
@@ -14,12 +14,12 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "iterative";
     repo = "reflink-copy";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-HxUAsqV5kjstfBfY/nEGJ3epUVT5WXoTqKerUggKDyo=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
+    inherit (finalAttrs) pname version src;
     hash = "sha256-TBKVf0kRRYn+1aYvhQHCHmJEsT0khFxp8iuyEWX9xyI=";
   };
 
@@ -38,4 +38,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ ambroisie ];
   };
-}
+})
