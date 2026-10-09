From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] swipeaerospace: sign app bundle
Date: Fri, 09 Oct 2026 13:00:02 +0000
Message-ID: <572115.patch.1b55f100148e@nixpkgs.nixlore.dev>
In-Reply-To: <572115@nixpkgs.nixlore.dev>
References: <572115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572115/commits/1b55f100148eaa11de8ea3d9cd39c3a2a93cb52c
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swipeaerospace/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swipeaerospace/package.nix b/pkgs/by-name/sw/swipeaerospace/package.nix
index 4e203765b0d4..30cac4810c7a 100644
--- a/pkgs/by-name/sw/swipeaerospace/package.nix
+++ b/pkgs/by-name/sw/swipeaerospace/package.nix
@@ -1,9 +1,9 @@
 {
   actool,
-  darwin,
   fetchFromGitHub,
   fetchSwiftPMDeps,
   lib,
+  rcodesign,
   stdenv,
   swift,
   swiftpm,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     swift
     swiftpm
     actool
-    darwin.autoSignDarwinBinariesHook
+    rcodesign
   ];
 
   postPatch = ''
@@ -92,6 +92,13 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  postFixup = ''
+    rcodesign sign \
+      --code-signature-flags runtime \
+      --entitlements-xml-file ${finalAttrs.src}/SwipeAeroSpace/SwipeAeroSpace.entitlements \
+      "$out/Applications/SwipeAeroSpace.app"
+  '';
+
   meta = {
     description = "Switch AeroSpace workspaces by swiping";
     homepage = "https://github.com/MediosZ/SwipeAeroSpace";
