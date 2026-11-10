From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] hyprsysteminfo: 0.1.3 -> 0.2.0
Date: Tue, 10 Nov 2026 17:53:09 +0000
Message-ID: <586289.patch.2964be88c715@nixpkgs.nixlore.dev>
In-Reply-To: <586289@nixpkgs.nixlore.dev>
References: <586289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586289/commits/2964be88c7156771a7a911d83674edca2f60f0f0
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprsysteminfo/package.nix | 38 +++++-----------------
 1 file changed, 8 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/hy/hyprsysteminfo/package.nix b/pkgs/by-name/hy/hyprsysteminfo/package.nix
index 9f2f505a767f..2cd379fe225b 100644
--- a/pkgs/by-name/hy/hyprsysteminfo/package.nix
+++ b/pkgs/by-name/hy/hyprsysteminfo/package.nix
@@ -2,58 +2,36 @@
   lib,
   gcc16Stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
-  qt6,
   pkg-config,
-  hyprutils,
+  glaze,
+  hyprtoolkit,
   pciutils,
-  hyprland-qt-support,
 }:
-let
-  inherit (lib.strings) makeBinPath;
-in
 gcc16Stdenv.mkDerivation (finalAttrs: {
   pname = "hyprsysteminfo";
-  version = "0.1.3";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprsysteminfo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KDxT9B+1SATWiZdUBAQvZu17vk3xmyXcw2Zy56bdWbY=";
+    hash = "sha256-xq8TlF1ZuHUs2t6eMe4jgbOmNJZynE3rke8KhEY8U+A=";
   };
 
-  patches = [
-    # Fix Qt6::WaylandClientPrivate not found
-    # https://github.com/hyprwm/hyprsysteminfo/pull/21
-    (fetchpatch {
-      url = "https://github.com/hyprwm/hyprsysteminfo/commit/fe81610278676d26ff47f62770ac238220285d3a.patch";
-      hash = "sha256-rfKyV0gkfXEhTcPHlAB+yxZ+92umBV22YOK9aLMMBhM=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
-    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
-    qt6.qtbase
-    qt6.qtdeclarative
-    qt6.qtsvg
-    qt6.qtwayland
-    hyprutils
-    hyprland-qt-support
+    (glaze.override { enableSSL = false; })
+    hyprtoolkit
+    pciutils
   ];
 
-  preFixup = ''
-    qtWrapperArgs+=(--prefix PATH : "${makeBinPath [ pciutils ]}")
-  '';
-
   meta = {
-    description = "Tiny qt6/qml application to display information about the running system";
+    description = "System info utility for Hyprland";
     homepage = "https://github.com/hyprwm/hyprsysteminfo";
     license = lib.licenses.bsd3;
     teams = [ lib.teams.hyprland ];
