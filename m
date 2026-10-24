From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] river-channel: 0.4.1 -> 0.5.2
Date: Sat, 24 Oct 2026 14:50:04 +0000
Message-ID: <578344.patch.eb7b7ec018ca@nixpkgs.nixlore.dev>
In-Reply-To: <578344@nixpkgs.nixlore.dev>
References: <578344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578344/commits/eb7b7ec018ca09461b926b94fac65f13125368d6
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-channel/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ri/river-channel/package.nix b/pkgs/by-name/ri/river-channel/package.nix
index 5fcbf27fb441..7f5096e0cfe5 100644
--- a/pkgs/by-name/ri/river-channel/package.nix
+++ b/pkgs/by-name/ri/river-channel/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromCodeberg,
-  zig,
+  zig_0_16,
   pkg-config,
   wayland-scanner,
   wayland-protocols,
@@ -12,9 +12,12 @@
   nix-update-script,
 }:
 
+let
+  zig = zig_0_16;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "river-channel";
-  version = "0.4.1";
+  version = "0.5.2";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -22,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Sivecano";
     repo = "channel";
     tag = finalAttrs.version;
-    hash = "sha256-AIP5SO7p2Z8fYeLSoIliSya2fQALV1xkkYfIRdHY6TQ=";
+    hash = "sha256-4OhtFcveAYuolOedTWetDDHffaFPmLsPieBWyUE5nvw=";
   };
 
   nativeBuildInputs = [
@@ -41,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   zigDeps = zig.fetchDeps {
     inherit (finalAttrs) src pname version;
-    hash = "sha256-RD/0GMhzh26P2Hxb/5ksLC4kvLNOG489ojbFwwscIr8=";
+    hash = "sha256-PTmOcKLX9H87yBLI7fbUgPQ0+eUTTjnvdsYar3aLhN4=";
   };
 
   postConfigure = ''
