From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lemmy-ui: modernize
Date: Sat, 08 Nov 2025 02:36:04 +0000
Message-ID: <459641.patch.a92c0fa8f6ea@nixpkgs.nixlore.dev>
In-Reply-To: <459641@nixpkgs.nixlore.dev>
References: <459641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459641/commits/a92c0fa8f6ea8d0ed3ac6cbc2a8b2fcdd77bdf57
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/lemmy/ui.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
index 85ce59d44ab6..298f1d8f3d4d 100644
--- a/pkgs/servers/web-apps/lemmy/ui.nix
+++ b/pkgs/servers/web-apps/lemmy/ui.nix
@@ -11,7 +11,6 @@
 
 let
   pinData = lib.importJSON ./pin.json;
-
 in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -23,7 +22,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     with finalAttrs;
     fetchFromGitHub {
       owner = "LemmyNet";
-      repo = pname;
+      repo = "lemmy-ui";
       rev = version;
       fetchSubmodules = true;
       hash = pinData.uiHash;
@@ -79,15 +78,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   distPhase = "true";
 
-  passthru.updateScript = ./update.py;
-  passthru.tests.lemmy-ui = nixosTests.lemmy;
-  passthru.commit_sha = finalAttrs.src.rev;
+  passthru = {
+    updateScript = ./update.py;
+    tests.lemmy-ui = nixosTests.lemmy;
+    commit_sha = finalAttrs.src.rev;
+  };
 
-  meta = with lib; {
+  meta = {
     description = "Building a federated alternative to reddit in rust";
     homepage = "https://join-lemmy.org/";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
       happysalada
       billewanick
       georgyo
