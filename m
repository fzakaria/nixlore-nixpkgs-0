From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.fava-investor: migrate to finalAttrs
Date: Wed, 11 Nov 2026 00:39:13 +0000
Message-ID: <586500.patch.10d3154d7f40@nixpkgs.nixlore.dev>
In-Reply-To: <586500@nixpkgs.nixlore.dev>
References: <586500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586500/commits/10d3154d7f404f382ab397e141ba1fe153f28baf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fava-investor/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fava-investor/default.nix b/pkgs/development/python-modules/fava-investor/default.nix
index c28a0ac89382..306be48fa68c 100644
--- a/pkgs/development/python-modules/fava-investor/default.nix
+++ b/pkgs/development/python-modules/fava-investor/default.nix
@@ -15,7 +15,8 @@
   tabulate,
   yfinance,
 }:
-buildPythonPackage rec {
+
+buildPythonPackage (finalAttrs: {
   pname = "fava-investor";
   version = "1.0.1";
   pyproject = true;
@@ -23,7 +24,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "redstreet";
     repo = "fava_investor";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-WuXbZcia0n9SoiCSB2SkMUjBHsMOA0gCIf9ZEU9pTPA=";
   };
 
@@ -64,4 +65,4 @@ buildPythonPackage rec {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ ambroisie ];
   };
-}
+})
