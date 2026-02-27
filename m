From: "prophetofxenu" <xenu@prophetofxenu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pymcuprog: use tag, support finalAttrs
Date: Fri, 27 Feb 2026 03:11:39 +0000
Message-ID: <494566.patch.84eca77efae2@nixpkgs.nixlore.dev>
In-Reply-To: <494566@nixpkgs.nixlore.dev>
References: <494566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494566/commits/84eca77efae2485aa8a4ee03695641aeffa9a9cf
X-GitHub-Login: prophetofxenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymcuprog/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pymcuprog/default.nix b/pkgs/development/python-modules/pymcuprog/default.nix
index b80af5b4a8b0..c5f26e9565a9 100644
--- a/pkgs/development/python-modules/pymcuprog/default.nix
+++ b/pkgs/development/python-modules/pymcuprog/default.nix
@@ -21,7 +21,7 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "pymcuprog";
   version = "3.19.4.61";
   pyproject = true;
@@ -29,9 +29,7 @@ buildPythonPackage {
   src = fetchFromGitHub {
     owner = "microchip-pic-avr-tools";
     repo = "pymcuprog";
-    # the repo currently does not tag releases, so using the
-    # commit ID for now
-    rev = "e2fa9a7f0b9cc413367c51b9ccf19d93cdca6c8";
+    tag = finalAttrs.version;
     hash = "sha256-RmFGQ6LbuwwM/WHr01nYGZYoWG7Qbasz/TL4r8l1NUk";
   };
 
@@ -66,4 +64,4 @@ buildPythonPackage {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ prophetofxenu ];
   };
-}
+})
