From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bumble: use finalAttrs
Date: Wed, 28 Oct 2026 04:57:00 +0000
Message-ID: <579927.patch.23e894e7d5ac@nixpkgs.nixlore.dev>
In-Reply-To: <579927@nixpkgs.nixlore.dev>
References: <579927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579927/commits/23e894e7d5ac45920e28f719f61cd62e65549037
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bumble/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bumble/default.nix b/pkgs/development/python-modules/bumble/default.nix
index 15179873d78b..1a2e4eeacbe3 100644
--- a/pkgs/development/python-modules/bumble/default.nix
+++ b/pkgs/development/python-modules/bumble/default.nix
@@ -26,7 +26,7 @@
   websockets,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "bumble";
   version = "0.0.236";
   pyproject = true;
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "google";
     repo = "bumble";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-CHCzR22gxiWSePOlxwmuCo38t9FwYnz9h7MghnIHvsM=";
   };
 
@@ -86,10 +86,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/google/bumble/releases/tag/${src.tag}";
+    changelog = "https://github.com/google/bumble/releases/tag/${finalAttrs.src.tag}";
     description = "Bluetooth Stack for Apps, Emulation, Test and Experimentation";
     homepage = "https://github.com/google/bumble";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.dotlambda ];
   };
-}
+})
