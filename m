From: "Alex Ionescu" <github@ionescu.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] owntracks-recorder: add updateScript
Date: Fri, 20 Nov 2026 10:22:29 +0000
Message-ID: <590798.patch.2c8c5f6c509a@nixpkgs.nixlore.dev>
In-Reply-To: <590798@nixpkgs.nixlore.dev>
References: <590798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590798/commits/2c8c5f6c509ac9334c1a07271552ddb5836efa16
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owntracks-recorder/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ow/owntracks-recorder/package.nix b/pkgs/by-name/ow/owntracks-recorder/package.nix
index 8f88f22977ca..9f027cdce828 100644
--- a/pkgs/by-name/ow/owntracks-recorder/package.nix
+++ b/pkgs/by-name/ow/owntracks-recorder/package.nix
@@ -13,6 +13,7 @@
   libconfig,
   testers,
   owntracks-recorder,
+  nix-update-script,
 }:
 let
   lua = lua5_2_compat;
@@ -71,10 +72,14 @@ stdenv.mkDerivation (finalAttrs: {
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
