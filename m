From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rofi-unwrapped: cleanup
Date: Sun, 14 Sep 2025 07:36:21 +0000
Message-ID: <442832.patch.d0453647d4f2@nixpkgs.nixlore.dev>
In-Reply-To: <442832@nixpkgs.nixlore.dev>
References: <442832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442832/commits/d0453647d4f23de95b191db8c03392e822e79888
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-unwrapped/package.nix | 35 ++++++++++++++--------
 1 file changed, 23 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ro/rofi-unwrapped/package.nix b/pkgs/by-name/ro/rofi-unwrapped/package.nix
index 4524d3fab92a..49c485e1385d 100644
--- a/pkgs/by-name/ro/rofi-unwrapped/package.nix
+++ b/pkgs/by-name/ro/rofi-unwrapped/package.nix
@@ -18,6 +18,7 @@
   pandoc,
   pango,
   pkg-config,
+  versionCheckHook,
   wayland,
   wayland-protocols,
   wayland-scanner,
@@ -32,22 +33,24 @@
   x11Support ? true,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rofi-unwrapped";
   version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "davatorium";
     repo = "rofi";
-    rev = version;
+    tag = finalAttrs.version;
     fetchSubmodules = true;
     hash = "sha256-akKwIYH9OoCh4ZE/bxKPCppxXsUhplvfRjSGsdthFk4=";
   };
 
   preConfigure = ''
     patchShebangs "script"
+
     # root not present in build /etc/passwd
-    sed -i 's/~root/~nobody/g' test/helper-expand.c
+    substituteInPlace test/helper-expand.c \
+      --replace-fail "~root" "~nobody"
   '';
 
   depsBuildBuild = [
@@ -91,22 +94,30 @@ stdenv.mkDerivation rec {
     xcbutilxrm
   ];
 
-  mesonFlags =
-    lib.optionals x11Support [ "-Dimdkit=true" ]
-    ++ lib.optionals (!waylandSupport) [ "-Dwayland=disabled" ]
-    ++ lib.optionals (!x11Support) [ "-Dxcb=disabled" ];
+  mesonFlags = [
+    (lib.mesonBool "imdkit" x11Support)
+    (lib.mesonEnable "wayland" waylandSupport)
+    (lib.mesonEnable "xcb" x11Support)
+  ];
 
   doCheck = false;
 
-  meta = with lib; {
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "-version";
+  doInstallCheck = true;
+
+  meta = {
     description = "Window switcher, run dialog and dmenu replacement";
     homepage = "https://github.com/davatorium/rofi";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    changelog = "https://github.com/davatorium/rofi/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       bew
       SchweGELBin
     ];
-    platforms = with platforms; linux;
+    platforms = lib.platforms.linux;
     mainProgram = "rofi";
   };
-}
+})
