From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hifiscan: use finalAttrs
Date: Thu, 11 Jun 2026 09:40:21 +0000
Message-ID: <530673.patch.f9ebebe9fc65@nixpkgs.nixlore.dev>
In-Reply-To: <530673@nixpkgs.nixlore.dev>
References: <530673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530673/commits/f9ebebe9fc65fb62a974646414d8a3a37ca2167c
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hifiscan/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hi/hifiscan/package.nix b/pkgs/by-name/hi/hifiscan/package.nix
index 41b7637f5cf0..a91b9515ed1d 100644
--- a/pkgs/by-name/hi/hifiscan/package.nix
+++ b/pkgs/by-name/hi/hifiscan/package.nix
@@ -3,14 +3,11 @@
   python3Packages,
   fetchPypi,
 }:
-let
+
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "hifiscan";
   version = "1.5.2";
-  hash = "sha256-8eystqjNdDP2X9beogRcsa+Wqu50uMHZv59jdc5GjUc=";
-in
-python3Packages.buildPythonApplication {
   format = "setuptools";
-  inherit pname version;
 
   pythonPath = with python3Packages; [
     eventkit
@@ -22,7 +19,8 @@ python3Packages.buildPythonApplication {
   ];
 
   src = fetchPypi {
-    inherit pname version hash;
+    inherit (finalAttrs) pname version;
+    hash = "sha256-8eystqjNdDP2X9beogRcsa+Wqu50uMHZv59jdc5GjUc=";
   };
 
   meta = {
@@ -32,4 +30,4 @@ python3Packages.buildPythonApplication {
     maintainers = with lib.maintainers; [ cab404 ];
     mainProgram = "hifiscan";
   };
-}
+})
