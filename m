From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vesktop: 1.6.9 -> 1.7.2
Date: Tue, 01 Dec 2026 22:13:16 +0000
Message-ID: <596311.patch.3686fe73e561@nixpkgs.nixlore.dev>
In-Reply-To: <596311@nixpkgs.nixlore.dev>
References: <596311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596311/commits/3686fe73e561d7f2ff73cd7dc1d6ece531a1b73a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8dd8598501b65bcec44df1248a2926dac67b596f)
---
 pkgs/by-name/ve/vesktop/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 1055eff9565a..5574a0d76e1e 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -12,6 +12,10 @@
   libicns,
   pipewire,
   libpulseaudio,
+  libx11,
+  libxrandr,
+  libxt,
+  libxtst,
   autoPatchelfHook,
   pnpm_12,
   fetchPnpmDeps,
@@ -30,13 +34,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vesktop";
-  version = "1.6.9";
+  version = "1.7.2";
 
   src = fetchFromGitHub {
     owner = "Vencord";
     repo = "Vesktop";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-UBk3wp1wuMqyY8KMSvc/URAw9awZMFQZrJgQe59PYmA=";
+    hash = "sha256-BvUcoCNUj+O5Qs3V2V4hvZJI6RwcxfmwmPFNYNQXX4U=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -48,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-efgDw/4orFP9kSWjtkyXcfkXsfYLx4LGTVNKfZ5LhdM=";
+    hash = "sha256-sPc/crZsQM2CNmCiwnxWKLDNMk/Vnsaao97NrUnwdow=";
   };
 
   nativeBuildInputs = [
@@ -58,8 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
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
 
