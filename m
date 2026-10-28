From: "Evert Provoost" <evert@eprovst.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] multiviewer-for-f1: enable GPU acceleration
Date: Wed, 28 Oct 2026 09:42:51 +0000
Message-ID: <579987.patch.e624a56453ab@nixpkgs.nixlore.dev>
In-Reply-To: <579987@nixpkgs.nixlore.dev>
References: <579987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579987/commits/e624a56453ab2c1cd31f7a16adcb2fc50e827d8b
X-GitHub-Login: eprovst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multiviewer-for-f1/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
index 034490c9ebe5..1e58e5612a47 100644
--- a/pkgs/by-name/mu/multiviewer-for-f1/package.nix
+++ b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
@@ -29,6 +29,8 @@
   libx11,
   libxcb,
   writeScript,
+  libGL,
+  libva,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "multiviewer-for-f1";
@@ -45,6 +47,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     autoPatchelfHook
   ];
 
+  runtimeDependencies = map lib.getLib [
+    libGL
+    libva
+  ];
+
   buildInputs = [
     alsa-lib
     at-spi2-atk
@@ -90,7 +97,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     makeWrapper "$out/share/multiviewer/multiviewer" $out/bin/multiviewer \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libudev0-shim ]}:\"$out/share/multiviewer\""
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          libudev0-shim
+          libGL
+          libva
+        ]
+      }:\"$out/share/multiviewer\""
 
     runHook postInstall
   '';
