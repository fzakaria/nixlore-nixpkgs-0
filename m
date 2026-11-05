From: "Nathan Mills" <38995150+Quipyowert2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stockpile: 0.5.0 -> 0.5.1
Date: Thu, 05 Nov 2026 05:42:31 +0000
Message-ID: <583478.patch.25b32763687b@nixpkgs.nixlore.dev>
In-Reply-To: <583478@nixpkgs.nixlore.dev>
References: <583478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583478/commits/25b32763687ba90e6482a507de6fac69c9bd81f9
X-GitHub-Login: Quipyowert2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/turtle/stockpile/releases/tag/0.5.1
---
 pkgs/by-name/st/stockpile/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stockpile/package.nix b/pkgs/by-name/st/stockpile/package.nix
index 7860c3378ea8..f1a9f9f0b301 100644
--- a/pkgs/by-name/st/stockpile/package.nix
+++ b/pkgs/by-name/st/stockpile/package.nix
@@ -11,17 +11,18 @@
   desktop-file-utils,
   appstream-glib,
   libadwaita,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stockpile";
-  version = "0.5.0";
+  version = "0.5.1";
 
   src = fetchFromCodeberg {
     owner = "turtle";
     repo = "stockpile";
     tag = finalAttrs.version;
-    hash = "sha256-e8mBZyZFGtiDGsAb4kyNOzLNA9GIE6X8buRJj6DCbxM=";
+    hash = "sha256-6RYd1vhArdH4s68QOSIDVPQqX2w+Dsa8HLVxCKPzYWo=";
   };
 
   postPatch = ''
@@ -42,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ libadwaita ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Keep count of restockable items";
     homepage = "https://codeberg.org/turtle/stockpile";
