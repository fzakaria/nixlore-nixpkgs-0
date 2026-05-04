From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] boring: add passthru.updateScript
Date: Mon, 04 May 2026 22:13:03 +0000
Message-ID: <516657.patch.5bdd5f5e3673@nixpkgs.nixlore.dev>
In-Reply-To: <516657@nixpkgs.nixlore.dev>
References: <516657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516657/commits/5bdd5f5e36736386db7f842224a7d8494064863d
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boring/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bo/boring/package.nix b/pkgs/by-name/bo/boring/package.nix
index 0fd622c9c5d0..fe6a9fdab8b1 100644
--- a/pkgs/by-name/bo/boring/package.nix
+++ b/pkgs/by-name/bo/boring/package.nix
@@ -5,6 +5,7 @@
   installShellFiles,
   lib,
   stdenv,
+  nix-update-script,
   testers,
 }:
 
@@ -38,10 +39,14 @@ buildGoModule (finalAttrs: {
       --zsh  <($out/bin/boring --shell zsh)
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = boring;
-    command = "boring version";
-    version = "boring ${finalAttrs.version}";
+  passthru = {
+    tests.version = testers.testVersion {
+      package = boring;
+      command = "boring version";
+      version = "boring ${finalAttrs.version}";
+    };
+
+    updateScript = nix-update-script { };
   };
 
   meta = {
