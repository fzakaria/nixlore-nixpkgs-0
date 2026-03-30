From: "Thies Oelerich" <thies.oelerich@tuwien.ac.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] plotjuggler: Added libraries to make drag and drop work on linux wayland
Date: Mon, 30 Mar 2026 14:11:45 +0000
Message-ID: <505016.patch.9aa49aa34f73@nixpkgs.nixlore.dev>
In-Reply-To: <505016@nixpkgs.nixlore.dev>
References: <505016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505016/commits/9aa49aa34f73ec202d9120a2af4388f1c5de4c1c
X-GitHub-Login: Thieso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/robotics/plotjuggler/default.nix           | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/science/robotics/plotjuggler/default.nix b/pkgs/applications/science/robotics/plotjuggler/default.nix
index 7bef5f50fe43..856908311a5e 100644
--- a/pkgs/applications/science/robotics/plotjuggler/default.nix
+++ b/pkgs/applications/science/robotics/plotjuggler/default.nix
@@ -19,6 +19,8 @@
   nlohmann_json,
   stdenv,
   libglvnd,
+  wrapQtAppsHook,
+  xorg,
 }:
 
 mkDerivation rec {
@@ -49,6 +51,7 @@ mkDerivation rec {
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
+    wrapQtAppsHook
   ];
 
   buildInputs = [
@@ -68,6 +71,13 @@ mkDerivation rec {
   ++ lib.optionals stdenv.isLinux [
     # OpenGL support on Linux
     libglvnd
+    # XCB libraries for drag and drop support
+    xorg.libxcb
+    xorg.xcbutil
+    xorg.xcbutilwm
+    xorg.xcbutilimage
+    xorg.xcbutilkeysyms
+    xorg.xcbutilrenderutil
   ];
 
   cmakeFlags = [
