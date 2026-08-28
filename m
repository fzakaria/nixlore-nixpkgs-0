From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlp: modernize
Date: Fri, 28 Aug 2026 03:48:12 +0000
Message-ID: <557241.patch.100bea1741c6@nixpkgs.nixlore.dev>
In-Reply-To: <557241@nixpkgs.nixlore.dev>
References: <557241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557241/commits/100bea1741c6fc5438ad4827a1f9b2339835586f
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tlp/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/tlp/default.nix b/pkgs/tools/misc/tlp/default.nix
index c66fa0e1de67..c7c8d464f1d1 100644
--- a/pkgs/tools/misc/tlp/default.nix
+++ b/pkgs/tools/misc/tlp/default.nix
@@ -28,14 +28,14 @@
   networkmanager,
   tlp-pd,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tlp";
   version = "1.10.2";
 
   src = fetchFromGitHub {
     owner = "linrunner";
     repo = "TLP";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-/xTg53eJ+AKrlG++nQGLsosaWzg1JrwGIGB2+h0MZDI=";
   };
 
@@ -141,6 +141,9 @@ stdenv.mkDerivation rec {
       rm -rf $out/share/metainfo
     '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   passthru.tests = {
     inherit tlp-pd;
   };
@@ -148,7 +151,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Advanced Power Management for Linux";
     homepage = "https://linrunner.de/en/tlp/docs/tlp-linux-advanced-power-management.html";
-    changelog = "https://github.com/linrunner/TLP/releases/tag/${version}";
+    changelog = "https://github.com/linrunner/TLP/releases/tag/${finalAttrs.src.tag}";
     platforms = lib.platforms.linux;
     mainProgram = "tlp";
     maintainers = with lib.maintainers; [
@@ -156,4 +159,4 @@ stdenv.mkDerivation rec {
     ];
     license = lib.licenses.gpl2Plus;
   };
-}
+})
