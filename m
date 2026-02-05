From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.xkcdpass: migrate to finalAttrs
Date: Thu, 05 Feb 2026 12:18:15 +0000
Message-ID: <487213.patch.29e1a939f4ec@nixpkgs.nixlore.dev>
In-Reply-To: <487213@nixpkgs.nixlore.dev>
References: <487213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487213/commits/29e1a939f4ec48d50631414f5ec71ffbabe92087
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xkcdpass/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/xkcdpass/default.nix b/pkgs/development/python-modules/xkcdpass/default.nix
index 6fbac68e468d..b572a6c55eb2 100644
--- a/pkgs/development/python-modules/xkcdpass/default.nix
+++ b/pkgs/development/python-modules/xkcdpass/default.nix
@@ -7,13 +7,13 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "xkcdpass";
   version = "1.30.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-ijprYCVdpA0OXIEkWCgCeMgtLBy5DkivvWd327+HlcM=";
   };
 
@@ -32,7 +32,7 @@ buildPythonPackage rec {
 
   postInstall = ''
     installManPage *.?
-    install -Dm444 -t $out/share/doc/${pname} README*
+    install -Dm444 -t $out/share/doc/${finalAttrs.pname} README*
   '';
 
   meta = {
@@ -42,4 +42,4 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ peterhoeg ];
     mainProgram = "xkcdpass";
   };
-}
+})
