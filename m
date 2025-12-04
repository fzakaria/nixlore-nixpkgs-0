From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] lomiri.libusermetrics: Fix compat with newer gsettings-qt
Date: Thu, 04 Dec 2025 09:40:40 +0000
Message-ID: <467786.patch.674dc8be5754@nixpkgs.nixlore.dev>
In-Reply-To: <467786@nixpkgs.nixlore.dev>
References: <467786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467786/commits/674dc8be57540f2ccaf3deb96dc6a60d97921043
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/development/libusermetrics/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/lomiri/development/libusermetrics/default.nix b/pkgs/desktops/lomiri/development/libusermetrics/default.nix
index 4be4ab92d133..4ae7541b553a 100644
--- a/pkgs/desktops/lomiri/development/libusermetrics/default.nix
+++ b/pkgs/desktops/lomiri/development/libusermetrics/default.nix
@@ -49,6 +49,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace doc/CMakeLists.txt \
       --replace-fail "\''${CMAKE_INSTALL_FULL_DATAROOTDIR}/doc/libusermetrics-doc" "\''${CMAKE_INSTALL_DOCDIR}"
+
+    # https://gitlab.com/ubports/development/core/libusermetrics/-/merge_requests/22
+    substituteInPlace src/libusermetricsoutput/GSettingsColorThemeProvider.h \
+      --replace-fail '<QGSettings/QGSettings>' '<QGSettings>'
   '';
 
   strictDeps = true;
