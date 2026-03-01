From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 76/94] python3Packages.ring-doorbell: migrate to finalAttrs
Date: Sun, 01 Mar 2026 11:34:20 +0000
Message-ID: <495495.patch.27f870c36d02@nixpkgs.nixlore.dev>
In-Reply-To: <495495@nixpkgs.nixlore.dev>
References: <495495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495495/commits/27f870c36d0244662abdc52a7c6cc1a96b66fc50
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ring-doorbell/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ring-doorbell/default.nix b/pkgs/development/python-modules/ring-doorbell/default.nix
index d89595d526d4..8fb6f9a5741b 100644
--- a/pkgs/development/python-modules/ring-doorbell/default.nix
+++ b/pkgs/development/python-modules/ring-doorbell/default.nix
@@ -21,14 +21,14 @@
   websockets,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ring-doorbell";
   version = "0.9.14";
   pyproject = true;
 
   src = fetchPypi {
     pname = "ring_doorbell";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-M99nwMuo0OziuJpNzuZgK69HtE+/wbOgheij1UwBaRc=";
   };
 
@@ -75,9 +75,9 @@ buildPythonPackage rec {
   meta = {
     description = "Library to communicate with Ring Door Bell";
     homepage = "https://github.com/tchellomello/python-ring-doorbell";
-    changelog = "https://github.com/tchellomello/python-ring-doorbell/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/tchellomello/python-ring-doorbell/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [ graham33 ];
     mainProgram = "ring-doorbell";
   };
-}
+})
