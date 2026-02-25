From: "sharno" <sharnoby3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pkgs/by-name/za/zagel: fix nixpkgs attribute names
Date: Wed, 25 Feb 2026 04:23:22 +0000
Message-ID: <493906.patch.5dd12335f0de@nixpkgs.nixlore.dev>
In-Reply-To: <493906@nixpkgs.nixlore.dev>
References: <493906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493906/commits/5dd12335f0de770ed9693115c8ee341a2c588904
X-GitHub-Login: sharno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zagel/package.nix | 50 +++++++++++++++----------------
 1 file changed, 24 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/za/zagel/package.nix b/pkgs/by-name/za/zagel/package.nix
index d6c38dbdb967..f03a9ce93f2f 100644
--- a/pkgs/by-name/za/zagel/package.nix
+++ b/pkgs/by-name/za/zagel/package.nix
@@ -1,18 +1,18 @@
 {
-  lib,
-  stdenv,
-  rustPlatform,
   fetchurl,
-  pkg-config,
-  wayland,
-  libxkbcommon,
-  libX11,
-  libXcursor,
-  libXi,
-  libXinerama,
-  libXrandr,
+  lib,
+  libx11,
   libxcb,
+  libxcursor,
+  libxi,
+  libxinerama,
+  libxkbcommon,
+  libxrandr,
+  pkg-config,
+  rustPlatform,
+  stdenv,
   udev,
+  wayland,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -26,22 +26,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoLock.lockFile = ./Cargo.lock;
 
-  nativeBuildInputs = [
-    pkg-config
-  ];
+  nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [
-    wayland
-    libxkbcommon
-    libX11
-    libXcursor
-    libXi
-    libXinerama
-    libXrandr
-    libxcb
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    udev
-  ];
+  buildInputs =
+    [
+      libx11
+      libxcb
+      libxcursor
+      libxi
+      libxinerama
+      libxkbcommon
+      libxrandr
+      wayland
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ udev ];
 
   meta = {
     description = "Desktop REST workbench with .http/.env collections and persisted state.";
