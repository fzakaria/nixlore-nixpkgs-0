From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.blocksat-cli: use finalAttrs
Date: Wed, 25 Nov 2026 14:18:12 +0000
Message-ID: <593092.patch.aa0487fa7a57@nixpkgs.nixlore.dev>
In-Reply-To: <593092@nixpkgs.nixlore.dev>
References: <593092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593092/commits/aa0487fa7a57fefddc6f942fb41ee135f992a4c3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blocksat-cli/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/blocksat-cli/default.nix b/pkgs/development/python-modules/blocksat-cli/default.nix
index 0dadda917445..4892f0893f19 100644
--- a/pkgs/development/python-modules/blocksat-cli/default.nix
+++ b/pkgs/development/python-modules/blocksat-cli/default.nix
@@ -14,7 +14,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "blocksat-cli";
   version = "2.5.2";
   pyproject = true;
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Blockstream";
     repo = "satellite";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-KwLUE8+/SJ178az/j9WONwwrTsos1vrsP2hpeczNt4Y=";
   };
 
@@ -66,9 +66,9 @@ buildPythonPackage rec {
   meta = {
     description = "Blockstream Satellite CLI";
     homepage = "https://github.com/Blockstream/satellite";
-    changelog = "https://github.com/Blockstream/satellite/releases/tag/${src.tag}";
+    changelog = "https://github.com/Blockstream/satellite/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ prusnak ];
     mainProgram = "blocksat-cli";
   };
-}
+})
