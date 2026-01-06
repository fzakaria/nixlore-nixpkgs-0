From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtgreet: fix build
Date: Tue, 06 Jan 2026 22:48:18 +0000
Message-ID: <477582.patch.3ac850c25a51@nixpkgs.nixlore.dev>
In-Reply-To: <477582@nixpkgs.nixlore.dev>
References: <477582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477582/commits/3ac850c25a5176419dac8903c1d524c4279e5ad3
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtgreet/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qt/qtgreet/package.nix b/pkgs/by-name/qt/qtgreet/package.nix
index 40068bec30ec..6c4d0d815f93 100644
--- a/pkgs/by-name/qt/qtgreet/package.nix
+++ b/pkgs/by-name/qt/qtgreet/package.nix
@@ -34,7 +34,15 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    kdePackages.wayqt
+    (kdePackages.wayqt.overrideAttrs (_: {
+      src = fetchFromGitLab {
+        owner = "desktop-frameworks";
+        repo = "wayqt";
+        rev = "2750cd93a3110bff6345f9e2a1a3090a3e3f7203";
+        hash = "sha256-WGIZ3OgeGkQWEzc/m0/Moo9Qgr3vg4dFfQhba2vx0do=";
+      };
+      patches = [ ];
+    }))
     qt6.qtbase
     dfl-ipc
     dfl-utils
@@ -47,6 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "dynpath" "${placeholder "out"}/var/lib/qtgreet")
   ];
 
+  NIX_LDFLAGS = "-lwayqt-utils-qt6";
+
   meta = {
     description = "Qt based greeter for greetd, to be run under wayfire or similar wlr-based compositors";
     homepage = "https://gitlab.com/marcusbritanicus/QtGreet";
