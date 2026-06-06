From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.before-after: modernize
Date: Sat, 06 Jun 2026 08:46:16 +0000
Message-ID: <528721.patch.37bcd412acf9@nixpkgs.nixlore.dev>
In-Reply-To: <528721@nixpkgs.nixlore.dev>
References: <528721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528721/commits/37bcd412acf90ec84b28c5dc3623f3181015888d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/before-after/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/before-after/default.nix b/pkgs/development/python-modules/before-after/default.nix
index 692af2f66298..5d6a58aad6d4 100644
--- a/pkgs/development/python-modules/before-after/default.nix
+++ b/pkgs/development/python-modules/before-after/default.nix
@@ -7,14 +7,16 @@
   lib,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "before-after";
   version = "1.0.1";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     pname = "before_after";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-x9T5uLi7UgldoUxLnFnqaz9bnqn9zop7/HLsrg9aP4U=";
   };
 
@@ -42,4 +44,4 @@ buildPythonPackage rec {
     maintainers = [ ];
     license = lib.licenses.gpl2Only;
   };
-}
+})
