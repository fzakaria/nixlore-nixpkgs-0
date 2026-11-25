From: "Alex Ionescu" <github@ionescu.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] owntracks-recorder: add updateScript
Date: Wed, 25 Nov 2026 10:07:17 +0000
Message-ID: <592968.patch.0b501de4fc45@nixpkgs.nixlore.dev>
In-Reply-To: <592968@nixpkgs.nixlore.dev>
References: <592968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592968/commits/0b501de4fc45306aebd97fe2d0b132139c9700ef
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2c8c5f6c509ac9334c1a07271552ddb5836efa16)
---
 pkgs/by-name/ow/owntracks-recorder/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ow/owntracks-recorder/package.nix b/pkgs/by-name/ow/owntracks-recorder/package.nix
index f51552a24125..39a92e35e288 100644
--- a/pkgs/by-name/ow/owntracks-recorder/package.nix
+++ b/pkgs/by-name/ow/owntracks-recorder/package.nix
@@ -13,6 +13,7 @@
   libconfig,
   testers,
   owntracks-recorder,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -68,10 +69,14 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = owntracks-recorder;
-    command = "ocat --version";
-    version = finalAttrs.version;
+  passthru = {
+    tests.version = testers.testVersion {
+      package = owntracks-recorder;
+      command = "ocat --version";
+      version = finalAttrs.version;
+    };
+
+    updateScript = nix-update-script { };
   };
 
   meta = {
