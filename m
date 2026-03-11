From: =?utf-8?q?Bastian_K=C3=B6cher?= <info@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.libplasma: Install generated headers
Date: Wed, 11 Mar 2026 12:28:03 +0000
Message-ID: <498862.patch.1795cb90723d@nixpkgs.nixlore.dev>
In-Reply-To: <498862@nixpkgs.nixlore.dev>
References: <498862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498862/commits/1795cb90723dc3e7a2f54bad56932266e1e96fc3
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`plasmashellwaylandintegration.h` includes generated headers and thus, these generated headers "leak" into downstream dependencies e.g. plasma-workspace. To fix this, the headers are put into the dev output.
---
 pkgs/kde/plasma/libplasma/default.nix               |  1 +
 .../plasma/libplasma/install-wayland-headers.patch  | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/kde/plasma/libplasma/install-wayland-headers.patch

diff --git a/pkgs/kde/plasma/libplasma/default.nix b/pkgs/kde/plasma/libplasma/default.nix
index 453c9d328f9e..99197335c1d9 100644
--- a/pkgs/kde/plasma/libplasma/default.nix
+++ b/pkgs/kde/plasma/libplasma/default.nix
@@ -11,6 +11,7 @@ mkKdeDerivation {
   patches = [
     # https://invent.kde.org/plasma/libplasma/-/merge_requests/1406
     ./rb-extracomponents.patch
+    ./install-wayland-headers.patch
   ];
 
   extraNativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/kde/plasma/libplasma/install-wayland-headers.patch b/pkgs/kde/plasma/libplasma/install-wayland-headers.patch
new file mode 100644
index 000000000000..958d1c62c87d
--- /dev/null
+++ b/pkgs/kde/plasma/libplasma/install-wayland-headers.patch
@@ -0,0 +1,13 @@
+diff --git a/src/plasmaquick/CMakeLists.txt b/src/plasmaquick/CMakeLists.txt
+index 1f1ad3172..19bd8a713 100644
+--- a/src/plasmaquick/CMakeLists.txt
++++ b/src/plasmaquick/CMakeLists.txt
+@@ -157,6 +157,8 @@ ecm_generate_export_header(PlasmaQuick
+ 
+ set(plasmaquick_LIB_INCLUDES
+     ${CMAKE_CURRENT_BINARY_DIR}/plasmaquick_export.h
++    ${CMAKE_CURRENT_BINARY_DIR}/qwayland-plasma-shell.h
++    ${CMAKE_CURRENT_BINARY_DIR}/wayland-plasma-shell-client-protocol.h
+ )
+ 
+ ecm_generate_headers(PlasmaQuick_CamelCase_HEADERS
