From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapfast: use finalAttrs
Date: Fri, 27 Nov 2026 15:27:57 +0000
Message-ID: <594226.patch.bd71d78408d1@nixpkgs.nixlore.dev>
In-Reply-To: <594226@nixpkgs.nixlore.dev>
References: <594226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594226/commits/bd71d78408d10627cf4e9f1cdd08d1ef7110d7f2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapfast/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/za/zapfast/package.nix b/pkgs/by-name/za/zapfast/package.nix
index 692fef0115c2..7fd7803f37d1 100644
--- a/pkgs/by-name/za/zapfast/package.nix
+++ b/pkgs/by-name/za/zapfast/package.nix
@@ -35,7 +35,7 @@ let
     libxrandr
   ];
 in
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zapfast";
   version = "0.21.3";
 
@@ -44,7 +44,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "crmne";
     repo = "zapfast";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-eDXn2wSXK7zYx+6ZUBP2r2ovjsGzHxR3G7REq+ermQY=";
   };
 
@@ -108,7 +108,7 @@ rustPlatform.buildRustPackage rec {
       cp "$out/bin/zapfast" "$app/MacOS/zapfast"
       icnsify packaging/macos/icon-1024.png -o "$app/Resources/zapfast.icns"
       substitute packaging/macos/Info.plist "$app/Info.plist" \
-        --replace-fail __VERSION__ "${version}"
+        --replace-fail __VERSION__ "${finalAttrs.version}"
     '';
 
   passthru.updateScript = nix-update-script { };
@@ -118,10 +118,10 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Fast native WhatsApp client";
     homepage = "https://zapfast.rocks";
-    changelog = "https://github.com/crmne/zapfast/releases/tag/v${version}";
+    changelog = "https://github.com/crmne/zapfast/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ iedame ];
     mainProgram = "zapfast";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-}
+})
