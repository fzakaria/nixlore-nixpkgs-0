From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] aquamarine: propagate dependencies
Date: Tue, 10 Nov 2026 17:53:00 +0000
Message-ID: <586289.patch.f36cfaf84025@nixpkgs.nixlore.dev>
In-Reply-To: <586289@nixpkgs.nixlore.dev>
References: <586289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586289/commits/f36cfaf84025c910d0eb4a396d7fa54dd6b846a2
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aq/aquamarine/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aq/aquamarine/package.nix b/pkgs/by-name/aq/aquamarine/package.nix
index 976c027a919c..6c629e3f7176 100644
--- a/pkgs/by-name/aq/aquamarine/package.nix
+++ b/pkgs/by-name/aq/aquamarine/package.nix
@@ -32,17 +32,25 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-/ccpiTctvwVY8msdVa3Ssj/iKV2LiY2+s72o0bUKFw4=";
   };
 
+  depsBuildBuild = [
+    pkg-config
+  ];
+
   nativeBuildInputs = [
     cmake
     hyprwayland-scanner
     pkg-config
   ];
 
+  propagatedBuildInputs = [
+    hyprutils
+    libdrm
+    wayland
+  ];
+
   buildInputs = [
     hwdata
-    hyprutils
     libdisplay-info
-    libdrm
     libffi
     libGL
     libinput
@@ -50,7 +58,6 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
     pixman
     seatd
     udev
-    wayland
     wayland-protocols
     wayland-scanner
   ];
