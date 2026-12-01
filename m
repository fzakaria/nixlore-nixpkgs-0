From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vesktop: 1.6.5-unstable-2026-07-16 -> 1.7.2
Date: Tue, 01 Dec 2026 22:43:37 +0000
Message-ID: <596317.patch.8b2b4096cf6c@nixpkgs.nixlore.dev>
In-Reply-To: <596317@nixpkgs.nixlore.dev>
References: <596317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596317/commits/8b2b4096cf6c1df0923b41e868e069aea4f1ed2c
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8dd8598501b65bcec44df1248a2926dac67b596f)
Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ve/vesktop/package.nix | 33 ++++++++++++++++++-----------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index f8ca4dcef6ba..ab41cfde7e9b 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -8,12 +8,16 @@
   makeDesktopItem,
   copyDesktopItems,
   vencord,
-  electron_43,
+  electron_45,
   libicns,
   pipewire,
   libpulseaudio,
+  libx11,
+  libxrandr,
+  libxt,
+  libxtst,
   autoPatchelfHook,
-  pnpm_11,
+  pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
   nodejs,
@@ -26,17 +30,17 @@
   withSystemVencord ? false,
 }:
 let
-  electron = electron_43;
+  electron = electron_45;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vesktop";
-  version = "1.6.5-unstable-2026-07-16";
+  version = "1.7.2";
 
   src = fetchFromGitHub {
     owner = "Vencord";
     repo = "Vesktop";
-    rev = "8a718e00785f1e17153e49c2d7ffae094e5cecef";
-    hash = "sha256-0t/1GIknc6NBW2E+BNZ/NTU+38IMVxEtOEXOwHkZrGo=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-BvUcoCNUj+O5Qs3V2V4hvZJI6RwcxfmwmPFNYNQXX4U=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -46,20 +50,19 @@ stdenv.mkDerivation (finalAttrs: {
       src
       patches
       ;
-    pnpm = pnpm_11;
-    fetcherVersion = 4;
-    hash = "sha256-xvb3DfqmcCyOpGHaGjeCJxClfVcHpdezyzxLXNiz72k=";
+    pnpm = pnpm_12;
+    fetcherVersion = 5;
+    hash = "sha256-sPc/crZsQM2CNmCiwnxWKLDNMk/Vnsaao97NrUnwdow=";
   };
 
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
-    pnpm_11
+    pnpm_12
     jq
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    # vesktop uses venmic, which is a shipped as a prebuilt node module
-    # and needs to be patched
+    # Vesktop ships prebuilt native Node modules that need to be patched.
     autoPatchelfHook
     copyDesktopItems
     # we use a script wrapper here for environment variable expansion at runtime
@@ -72,8 +75,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    # Required by the bundled venmic module for screen-share audio.
     libpulseaudio
     pipewire
+    # Required by the bundled uiohook-napi module for global keybinds.
+    libx11
+    libxrandr
+    libxt
+    libxtst
     (lib.getLib stdenv.cc.cc)
   ];
 
