From: =?utf-8?q?=E2=9C=BF_corey?= <corey@x64.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 29 Oct 2025 17:41:14 +0000
Message-ID: <456785.patch.9ae0bae5a214@nixpkgs.nixlore.dev>
In-Reply-To: <456785@nixpkgs.nixlore.dev>
References: <456785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456785/commits/9ae0bae5a214a556bc08f32de7756ba1f41f34bc
X-GitHub-Login: stackptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Rafael Ieda <60272+iedame@users.noreply.github.com>
---
 pkgs/by-name/tr/transmissionic/package.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/tr/transmissionic/package.nix b/pkgs/by-name/tr/transmissionic/package.nix
index 067fe87a0460..bd9079e1be53 100644
--- a/pkgs/by-name/tr/transmissionic/package.nix
+++ b/pkgs/by-name/tr/transmissionic/package.nix
@@ -3,14 +3,14 @@
   buildNpmPackage,
   fetchFromGitHub,
 }:
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "transmissionic";
-  version = "v1.8.0";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "6c65726f79";
     repo = "Transmissionic";
-    rev = version;
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ROJljJuNqViNs2axQppxpbDByDL82yhbGIDDV9UQeZ8=";
   };
 
@@ -26,13 +26,11 @@ buildNpmPackage rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Remote for Transmission Daemon";
     homepage = "https://github.com/6c65726f79/Transmissionic";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      stackptr
-    ];
-    platforms = platforms.all;
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.stackptr ];
+    platforms = lib.platforms.all;
   };
-}
+})
