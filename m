From: "bokicoder" <1556588440@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpu-screen-recorder-gtk: fix tray icons
Date: Thu, 08 Oct 2026 07:59:10 +0000
Message-ID: <571637.patch.0e62870a4780@nixpkgs.nixlore.dev>
In-Reply-To: <571637@nixpkgs.nixlore.dev>
References: <571637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571637/commits/0e62870a4780ff97e2e61a993945d4a6c21bb82f
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
index 009723c9435e..2ce345bc1478 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
@@ -54,6 +54,19 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
 
+  postPatch =
+    let
+      x =
+        state:
+        "/usr/share/icons/hicolor/32x32/status/com.dec05eba.gpu_screen_recorder.tray-${state}.png com.dec05eba.gpu_screen_recorder.tray-${state}";
+    in
+    ''
+      substituteInPlace src/main.cpp \
+        --replace-fail ${x "idle"} \
+        --replace-fail ${x "recording"} \
+        --replace-fail ${x "paused"}
+    '';
+
   preFixup =
     let
       gpu-screen-recorder-wrapped = gpu-screen-recorder.override {
