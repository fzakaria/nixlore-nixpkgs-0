From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poop: adopt by puiyq
Date: Tue, 25 Nov 2025 04:37:44 +0000
Message-ID: <464798.patch.1b2778802098@nixpkgs.nixlore.dev>
In-Reply-To: <464798@nixpkgs.nixlore.dev>
References: <464798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464798/commits/1b2778802098c9e9ab35e38f86f8626da805f0e4
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poop/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/po/poop/package.nix b/pkgs/by-name/po/poop/package.nix
index 107fade87c08..ad25fd8920f1 100644
--- a/pkgs/by-name/po/poop/package.nix
+++ b/pkgs/by-name/po/poop/package.nix
@@ -5,14 +5,14 @@
   zig_0_13,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "poop";
   version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "andrewrk";
     repo = "poop";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-zrqR/TTELhsBIX42PysFsHPRs8Lx/zHcmi+VMDw1SdQ=";
   };
 
@@ -20,13 +20,13 @@ stdenv.mkDerivation rec {
     zig_0_13.hook
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Compare the performance of multiple commands with a colorful terminal user interface";
     homepage = "https://github.com/andrewrk/poop";
-    changelog = "https://github.com/andrewrk/poop/releases/tag/${src.rev}";
-    license = licenses.mit;
-    maintainers = [ ];
-    platforms = platforms.linux;
+    changelog = "https://github.com/andrewrk/poop/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ puiyq ];
+    platforms = lib.platforms.linux;
     mainProgram = "poop";
   };
-}
+})
