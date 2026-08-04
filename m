From: "ShouviT" <showhy@proton.me>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_goofcord:_2.2.1_=E2=86=92_2.3.0?=
Date: Tue, 04 Aug 2026 19:03:10 +0000
Message-ID: <549255.patch.c01c1a32da90@nixpkgs.nixlore.dev>
In-Reply-To: <549255@nixpkgs.nixlore.dev>
References: <549255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549255/commits/c01c1a32da9040f6d3c0c13489e822847d2a2e84
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goofcord/goofbind-addon.nix  | 59 ++++++++++++++++++++
 pkgs/by-name/go/goofcord/node-modules.nix    |  4 +-
 pkgs/by-name/go/goofcord/package.nix         |  8 +--
 pkgs/by-name/go/goofcord/patchcord-addon.nix |  4 +-
 pkgs/by-name/go/goofcord/venbind-addon.nix   | 56 -------------------
 5 files changed, 67 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/go/goofcord/goofbind-addon.nix
 delete mode 100644 pkgs/by-name/go/goofcord/venbind-addon.nix

diff --git a/pkgs/by-name/go/goofcord/goofbind-addon.nix b/pkgs/by-name/go/goofcord/goofbind-addon.nix
new file mode 100644
index 000000000000..7c770482679c
--- /dev/null
+++ b/pkgs/by-name/go/goofcord/goofbind-addon.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  libx11,
+  libxtst,
+  libxdmcp,
+  libxkbfile,
+  libxkbcommon,
+  libxcb,
+  wayland,
+  xorgproto,
+  libxi,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "goofbind";
+  version = "0.1.7";
+
+  src = fetchFromGitHub {
+    owner = "Milkshiift";
+    repo = "goofbind";
+
+    # Fetch commit from repo, until the tag version is released
+    rev = "703237071f61d1ceede8076b0015488773a7c4ae";
+    hash = "sha256-XAt0ThqDRPun5nrp1sFWEeX3vEIGOpXpwQsx1I4bfqA=";
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-GAtNCaMFAbgHktLU+/rQGfbjVEY4iFCmfuQw0y5wFcY=";
+
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+    pkg-config
+    cmake
+  ];
+
+  buildInputs = [
+    libx11
+    libxtst
+    libxdmcp
+    libxkbfile
+    libxkbcommon
+    libxcb
+    wayland
+    libxi
+    xorgproto
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "Native module for Vencord";
+    homepage = "https://github.com/tuxinal/venbind";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/go/goofcord/node-modules.nix b/pkgs/by-name/go/goofcord/node-modules.nix
index 066afae408b5..9babac19aefe 100644
--- a/pkgs/by-name/go/goofcord/node-modules.nix
+++ b/pkgs/by-name/go/goofcord/node-modules.nix
@@ -50,8 +50,8 @@ stdenv.mkDerivation {
 
   outputHash =
     {
-      x86_64-linux = "sha256-2PH4qa4M/y4AzVT9dW4BK1jE3RWSr+NWY1AhU3cfUTE=";
-      aarch64-linux = "sha256-RGJGUdp3i6Q/tCuQ42NfF4eFGrrgoyhx1l14fPwlCN8=";
+      x86_64-linux = "sha256-J26DRSUa/C7lvI8JFPQ92yj4zUVnD+SPkKwRQA9ITB8=";
+      aarch64-linux = "sha256-WIjcl//+OGB5J6Dp4Q2x24MA/cWqdtHYNwBBOgCD/tU=";
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system}");
   outputHashAlgo = "sha256";
diff --git a/pkgs/by-name/go/goofcord/package.nix b/pkgs/by-name/go/goofcord/package.nix
index 82cd5f0174f3..a6d506f7d53a 100644
--- a/pkgs/by-name/go/goofcord/package.nix
+++ b/pkgs/by-name/go/goofcord/package.nix
@@ -17,17 +17,17 @@
 }:
 let
   patchcordAddon = callPackage ./patchcord-addon.nix { };
-  venbindAddon = callPackage ./venbind-addon.nix { };
+  goofbindAddon = callPackage ./goofbind-addon.nix { };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "goofcord";
-  version = "2.2.1";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "Milkshiift";
     repo = "GoofCord";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qcgEUkPh671q9aJtge+PSbBTrg7vY+iz+H+SKXPFqFI=";
+    hash = "sha256-cg9NVL/dPIQ9xyMrUmWd42HxEsTSnhUGiqB7qaU2LuQ=";
   };
 
   nativeBuildInputs = [
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
     GOOFCORD_PATCHCORD_PATH = "${patchcordAddon}/bin/patchcord";
-    GOOFCORD_VENBIND_PATH = "${venbindAddon}/lib/libvenbind.so";
+    GOOFCORD_VENBIND_PATH = "${goofbindAddon}/lib/libvenbind.so";
   };
 
   configurePhase = ''
diff --git a/pkgs/by-name/go/goofcord/patchcord-addon.nix b/pkgs/by-name/go/goofcord/patchcord-addon.nix
index a78dcd221439..466fac8c5b04 100644
--- a/pkgs/by-name/go/goofcord/patchcord-addon.nix
+++ b/pkgs/by-name/go/goofcord/patchcord-addon.nix
@@ -10,8 +10,8 @@ rustPlatform.buildRustPackage {
   src = fetchFromGitHub {
     owner = "Milkshiift";
     repo = "patchcord";
-    rev = "f2611630f143a53b46514d4916af0971d7aab2b5";
-    hash = "sha256-VTHS5psVqg4RjSrAs9vPkixsVwwIYE2E4o0vXVN58tE=";
+    rev = "cb0d3d48f0c217e9621c48c576ec340fdfd9b9b7";
+    hash = "sha256-MYcLrDVnyhNZ0Wb/X6dNEtc4S1K6k9/XBUyaNCeTli4=";
   };
 
   cargoHash = "sha256-/IbHvs9SEuulNcWkihwFwaFcqMM0rdFBVjCWgUu7dys=";
diff --git a/pkgs/by-name/go/goofcord/venbind-addon.nix b/pkgs/by-name/go/goofcord/venbind-addon.nix
deleted file mode 100644
index 91be6a072bb5..000000000000
--- a/pkgs/by-name/go/goofcord/venbind-addon.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  libx11,
-  libxtst,
-  libxdmcp,
-  libxkbfile,
-  libxkbcommon,
-  libxcb,
-  wayland,
-  xorgproto,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "venbind";
-  version = "0.1.7";
-
-  src = fetchFromGitHub {
-    owner = "tuxinal";
-    repo = "venbind";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-6gPyQ6JjqvM2AUuIxCfO0nOLJfyQTX5bbsbKDzlNSqo=";
-    fetchSubmodules = true;
-  };
-
-  cargoHash = "sha256-FZTXj8f+ezRhElovKhF3khWc5SqC+22tDHlFe9IHuwo=";
-
-  nativeBuildInputs = [
-    rustPlatform.bindgenHook
-    pkg-config
-    cmake
-  ];
-
-  buildInputs = [
-    libx11
-    libxtst
-    libxdmcp
-    libxkbfile
-    libxkbcommon
-    libxcb
-    wayland
-    xorgproto
-  ];
-
-  doCheck = false;
-
-  meta = {
-    description = "Native module for Vencord";
-    homepage = "https://github.com/tuxinal/venbind";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
-  };
-})
