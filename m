From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprpolkitagent: 0.1.3 -> 0.2.0
Date: Fri, 16 Oct 2026 05:36:37 +0000
Message-ID: <574711.patch.7dfe0023505e@nixpkgs.nixlore.dev>
In-Reply-To: <574711@nixpkgs.nixlore.dev>
References: <574711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574711/commits/7dfe0023505e6a7080fb1b2127f9884931ff2191
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/hyprwm/hyprpolkitagent/releases/tag/v0.2.0
---
 pkgs/by-name/hy/hyprpolkitagent/package.nix | 38 ++++++++++++++-------
 1 file changed, 25 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/hy/hyprpolkitagent/package.nix b/pkgs/by-name/hy/hyprpolkitagent/package.nix
index 5c9b8f16b807..f4323f0ffb49 100644
--- a/pkgs/by-name/hy/hyprpolkitagent/package.nix
+++ b/pkgs/by-name/hy/hyprpolkitagent/package.nix
@@ -4,42 +4,54 @@
   cmake,
   pkg-config,
   fetchFromGitHub,
-  hyprland-qt-support,
   hyprutils,
-  kdePackages,
+  hyprtoolkit,
+  hyprgraphics,
+  hyprlang,
+  aquamarine,
+  pixman,
+  libdrm,
+  sdbus-cpp_2,
   polkit,
-  qt6,
+  systemd,
+  cairo,
+  pango,
+  libxkbcommon,
 }:
 gcc16Stdenv.mkDerivation (finalAttrs: {
   pname = "hyprpolkitagent";
-  version = "0.1.3";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprpolkitagent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-39xQ6iitVz9KVJz6PPRR+pkS5hBogq25BDd24eUDOQg=";
+    hash = "sha256-Ygn+TD4GI3jSKCBNohgITdSicAgMCDq1lJzNN5QR/5o=";
   };
 
   nativeBuildInputs = [
     cmake
     pkg-config
-    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
-    hyprland-qt-support
     hyprutils
-    kdePackages.kirigami-addons
-    kdePackages.polkit-qt-1
+    hyprtoolkit
+    hyprgraphics
+    hyprlang
+    aquamarine
+    pixman
+    libdrm
+    sdbus-cpp_2
     polkit
-    qt6.qtbase
-    qt6.qtsvg
-    qt6.qtwayland
+    systemd
+    cairo
+    pango
+    libxkbcommon
   ];
 
   meta = {
-    description = "Polkit authentication agent written in QT/QML";
+    description = "Polkit authentication agent built with hyprtoolkit";
     homepage = "https://github.com/hyprwm/hyprpolkitagent";
     license = lib.licenses.bsd3;
     teams = [ lib.teams.hyprland ];
