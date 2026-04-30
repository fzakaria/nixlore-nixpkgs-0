From: "Samuel Rounce" <me@samuelrounce.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oversteer: fix changelog url
Date: Thu, 30 Apr 2026 08:23:07 +0000
Message-ID: <515000.patch.cd5dd79f0b12@nixpkgs.nixlore.dev>
In-Reply-To: <515000@nixpkgs.nixlore.dev>
References: <515000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515000/commits/cd5dd79f0b1207673adea87cced94ced12c5d97b
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changelog URL was invalid (detected via #514132).
Cleaned up weird version passing introduced in #362937 which
broke the changelog url.
---
 pkgs/by-name/ov/oversteer/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ov/oversteer/package.nix b/pkgs/by-name/ov/oversteer/package.nix
index 0b00fbb43108..f2ba9d480d4d 100644
--- a/pkgs/by-name/ov/oversteer/package.nix
+++ b/pkgs/by-name/ov/oversteer/package.nix
@@ -34,18 +34,17 @@ let
     ]
   );
 
-  version = "0.8.3";
 in
-stdenv.mkDerivation {
-  inherit version;
+stdenv.mkDerivation (finalAttrs: {
+  version = "0.8.3";
 
   pname = "oversteer";
 
   src = fetchFromGitHub {
     owner = "berarma";
     repo = "oversteer";
-    rev = "v${version}";
-    sha256 = "sha256-X58U7lFH53nCaXnE7uXgV7aea6qntNfH5TIt68xSefY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-X58U7lFH53nCaXnE7uXgV7aea6qntNfH5TIt68xSefY=";
   };
 
   buildInputs = [
@@ -101,11 +100,11 @@ stdenv.mkDerivation {
 
   meta = {
     homepage = "https://github.com/berarma/oversteer";
-    changelog = "https://github.com/berarma/oversteer/releases/tag/${version}";
+    changelog = "https://github.com/berarma/oversteer/releases/tag/${finalAttrs.src.tag}";
     description = "Steering Wheel Manager for Linux";
     mainProgram = "oversteer";
     license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.srounce ];
     platforms = lib.platforms.unix;
   };
-}
+})
