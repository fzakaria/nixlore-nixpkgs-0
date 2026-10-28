From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] hyprland: 0.56.2 -> 0.57.0
Date: Wed, 28 Oct 2026 11:12:58 +0000
Message-ID: <580006.patch.6e9eb20b10b5@nixpkgs.nixlore.dev>
In-Reply-To: <580006@nixpkgs.nixlore.dev>
References: <580006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580006/commits/6e9eb20b10b5d767a90bf1801c6335060cdf37a6
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland/info.json   | 10 +++++-----
 pkgs/by-name/hy/hyprland/package.nix | 16 ++++++++++++----
 2 files changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/info.json b/pkgs/by-name/hy/hyprland/info.json
index 17dc90147fc3..b239827c3505 100644
--- a/pkgs/by-name/hy/hyprland/info.json
+++ b/pkgs/by-name/hy/hyprland/info.json
@@ -1,7 +1,7 @@
 {
-  "branch": "v0.56.2-b",
-  "commit_hash": "efb50993780079460b0cbed1363e2166a2de1d9f",
-  "commit_message": "[gha] Nix: update inputs",
-  "date": "2026-08-05",
-  "tag": "v0.56.2"
+  "branch": "main",
+  "commit_hash": "0aa6745f705f2c4b0a5004eb019ef76e5bbdb426",
+  "commit_message": "VERSION: bump to 0.57.0",
+  "date": "2026-10-28",
+  "tag": "v0.57.0"
 }
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index bdb4625052fb..058333ffe9c9 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -22,6 +22,7 @@
   hyprwayland-scanner,
   lcms2,
   libGL,
+  libcanberra,
   libdrm,
   libei,
   libexecinfo,
@@ -37,6 +38,7 @@
   python3,
   re2,
   readline,
+  sdbus-cpp_2,
   systemdLibs,
   tomlplusplus,
   udis86,
@@ -89,19 +91,19 @@ let
 in
 customStdenv.mkDerivation (finalAttrs: {
   pname = "hyprland" + optionalString debug "-debug";
-  version = "0.56.2";
+  version = "0.57.0";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprland";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IptZjFf/bE9lv8SQLef4Wmn3KOs3BwchYr6aFcCJ9NI=";
+    hash = "sha256-MMn1clKPz3FyrFEq39OqXZ2SO3QBaOOFtAFVIcO+VvU=";
   };
 
   postPatch = ''
     # Relax glaze dependency
     # FIXME: this shouldn't be needed once the upstream code will adopt it
-    substituteInPlace CMakeLists.txt start/CMakeLists.txt hyprpm/CMakeLists.txt \
+    substituteInPlace start/CMakeLists.txt hyprpm/CMakeLists.txt \
       --replace-fail "glaze 7...<8" "glaze"
 
     # Fix hardcoded paths to /usr installation
@@ -158,15 +160,20 @@ customStdenv.mkDerivation (finalAttrs: {
     [
       aquamarine
       cairo
-      glaze
+      (glaze.override {
+        enableSSL = false;
+        enableInterop = false;
+      })
       glslang
       hyprcursor.dev
       hyprgraphics
       hyprland-protocols
       hyprlang
       hyprutils
+      hyprwire
       lcms2
       libGL
+      libcanberra
       libdrm
       libei
       libgbm
@@ -180,6 +187,7 @@ customStdenv.mkDerivation (finalAttrs: {
       pciutils
       re2
       readline
+      sdbus-cpp_2
       tomlplusplus
       udis86
       wayland
