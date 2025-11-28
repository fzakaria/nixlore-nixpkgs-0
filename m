From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] imv: use lib.mesonEnable consistently
Date: Fri, 28 Nov 2025 04:59:53 +0000
Message-ID: <465831.patch.9820e2e685e8@nixpkgs.nixlore.dev>
In-Reply-To: <465831@nixpkgs.nixlore.dev>
References: <465831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465831/commits/9820e2e685e836352899f4fee208fbcff655496c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
(cherry picked from commit 8b969c0baeeca5b36af1d9f89908e6d7513fd622)
---
 pkgs/by-name/im/imv/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/im/imv/package.nix b/pkgs/by-name/im/imv/package.nix
index 1bc876928f24..12e3ee72f1a6 100644
--- a/pkgs/by-name/im/imv/package.nix
+++ b/pkgs/by-name/im/imv/package.nix
@@ -75,9 +75,7 @@ let
     libjpeg = libjpeg_turbo;
   };
 
-  backendFlags = map (
-    b: if builtins.elem b withBackends then "-D${b}=enabled" else "-D${b}=disabled"
-  ) (builtins.attrNames backends);
+  backendFlags = map (b: lib.mesonEnable b (lib.elem b withBackends)) (lib.attrNames backends);
 in
 
 # check that given window system is valid
@@ -103,9 +101,9 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   mesonFlags = [
-    "-Dwindows=${withWindowSystem}"
-    "-Dtest=enabled"
-    "-Dman=enabled"
+    (lib.mesonOption "windows" withWindowSystem)
+    (lib.mesonEnable "test" finalAttrs.finalPackage.doCheck)
+    (lib.mesonEnable "man" true)
   ]
   ++ backendFlags;
 
