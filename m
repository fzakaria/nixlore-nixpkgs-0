From: "Enrico Stemmer" <enrico@h3rmt.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprshell: wrap program
Date: Fri, 03 Oct 2025 22:50:13 +0000
Message-ID: <448360.patch.611c77912492@nixpkgs.nixlore.dev>
In-Reply-To: <448360@nixpkgs.nixlore.dev>
References: <448360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448360/commits/611c77912492f7195223da1cd52835d4abf02b33
X-GitHub-Login: H3rmt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add gcc to path and hyprland into include path to build plugin during runtime
---
 pkgs/by-name/hy/hyprshell/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/hy/hyprshell/package.nix b/pkgs/by-name/hy/hyprshell/package.nix
index 9a7b6fecc9c6..4f8324668b57 100644
--- a/pkgs/by-name/hy/hyprshell/package.nix
+++ b/pkgs/by-name/hy/hyprshell/package.nix
@@ -7,6 +7,8 @@
   gtk4,
   gtk4-layer-shell,
   hyprland,
+  gcc,
+  pixman,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -32,6 +34,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gtk4-layer-shell
   ];
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : '${lib.makeBinPath [ gcc ]}'
+      --prefix CPATH : '${
+        lib.makeIncludePath (
+          hyprland.buildInputs
+          ++ [
+            hyprland
+            pixman
+          ]
+        )
+      }'
+    )
+  '';
+
   meta = {
     description = "Modern GTK4-based window switcher and application launcher for Hyprland";
     mainProgram = "hyprshell";
