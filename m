From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scroll-reverser: Add update script
Date: Thu, 16 Jul 2026 16:17:28 +0000
Message-ID: <542636.patch.50bb2745c7b1@nixpkgs.nixlore.dev>
In-Reply-To: <542636@nixpkgs.nixlore.dev>
References: <542636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542636/commits/50bb2745c7b1b4432c421a38d59489498778998b
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scroll-reverser/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/sc/scroll-reverser/package.nix b/pkgs/by-name/sc/scroll-reverser/package.nix
index 8e494fb4a888..3b4fdffeaa7b 100644
--- a/pkgs/by-name/sc/scroll-reverser/package.nix
+++ b/pkgs/by-name/sc/scroll-reverser/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchurl,
   unzip,
+  nix-update-script,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "scroll-reverser";
@@ -26,9 +27,19 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "v([0-9]*.*)"
+      "--url"
+      "https://github.com/pilotmoon/Scroll-Reverser"
+    ];
+  };
+
   meta = {
     description = "Tool to reverse the direction of scrolling";
     homepage = "https://pilotmoon.com/scrollreverser/";
+    changelog = "https://github.com/pilotmoon/Scroll-Reverser/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       stackptr
