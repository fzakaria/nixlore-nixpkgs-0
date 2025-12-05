From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cosmic-term: add darwin support
Date: Fri, 05 Dec 2025 11:26:46 +0000
Message-ID: <468067.patch.f896280b60d6@nixpkgs.nixlore.dev>
In-Reply-To: <468067@nixpkgs.nixlore.dev>
References: <468067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468067/commits/f896280b60d6c4718c487378b64f0572287a4c39
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-term/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
index ddec82d42938..5197ccfabf59 100644
--- a/pkgs/by-name/co/cosmic-term/package.nix
+++ b/pkgs/by-name/co/cosmic-term/package.nix
@@ -27,6 +27,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-gLPNX9CEortxDPM9+QYiHlCTPINnoYL1P90HWVPcezY=";
 
+  postPatch = ''
+    substituteInPlace $cargoDepsCopy/cosmic-files-*/src/operation/mod.rs \
+      --replace-fail 'return OperationError::from_msg("Restoring from trash is not supported on macos");' \
+                     'return Err(OperationError::from_msg("Restoring from trash is not supported on macos"));'
+  '';
+
   nativeBuildInputs = [
     just
     pkg-config
@@ -36,12 +42,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     fontconfig
     freetype
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libinput
   ];
 
   dontUseJustBuild = true;
   dontUseJustCheck = true;
 
+  # Default features include wayland, dbus and secret-service,
+  # which we don't want on darwin.
+  buildNoDefaultFeatures = stdenv.hostPlatform.isDarwin;
+  buildFeatures = lib.optionals stdenv.hostPlatform.isDarwin [
+    "wgpu"
+  ];
+
   justFlags = [
     "--set"
     "prefix"
@@ -75,7 +90,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Terminal for the COSMIC Desktop Environment";
     license = lib.licenses.gpl3Only;
     teams = [ lib.teams.cosmic ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     mainProgram = "cosmic-term";
   };
 })
