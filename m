From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pycryptodome: use finalAttrs
Date: Sat, 14 Nov 2026 17:30:47 +0000
Message-ID: <588284.patch.40809281139e@nixpkgs.nixlore.dev>
In-Reply-To: <588284@nixpkgs.nixlore.dev>
References: <588284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588284/commits/40809281139e7ab9981f15dbbb24a671e7ece906
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 229f31bf55de3fef6b2d6ef0619b9cc4c40b2482)
---
 pkgs/development/python-modules/pycryptodome/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pycryptodome/default.nix b/pkgs/development/python-modules/pycryptodome/default.nix
index d450b1be74e4..687ea7ba0b5d 100644
--- a/pkgs/development/python-modules/pycryptodome/default.nix
+++ b/pkgs/development/python-modules/pycryptodome/default.nix
@@ -10,7 +10,7 @@
 let
   test-vectors = callPackage ./vectors.nix { };
 in
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pycryptodome";
   version = "3.24.1";
   pyproject = true;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Legrandin";
     repo = "pycryptodome";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ZJ71vVqSeDg6TL8UTKjTQ+2RM8kb4aIgAev7CEqEWEI=";
   };
 
@@ -36,11 +36,11 @@ buildPythonPackage rec {
   meta = {
     description = "Self-contained cryptographic library";
     homepage = "https://github.com/Legrandin/pycryptodome";
-    changelog = "https://github.com/Legrandin/pycryptodome/blob/${src.tag}/Changelog.rst";
+    changelog = "https://github.com/Legrandin/pycryptodome/blob/${finalAttrs.src.tag}/Changelog.rst";
     license = with lib.licenses; [
       bsd2 # and
       asl20
     ];
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
