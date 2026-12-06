From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/53] urdf-viz: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:38 +0000
Message-ID: <598188.patch.962b10df786e@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/962b10df786ef122840c9386987b5cc218e1687a
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does not ship a Cargo.lock, so the vendored one has to be
regenerated on every update. Use cargoLock.lockFile instead of
lockFileContents so that nix-update can find the lockfile.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ur/urdf-viz/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ur/urdf-viz/package.nix b/pkgs/by-name/ur/urdf-viz/package.nix
index 1f1eee83da39..d590984ccd8e 100644
--- a/pkgs/by-name/ur/urdf-viz/package.nix
+++ b/pkgs/by-name/ur/urdf-viz/package.nix
@@ -10,6 +10,7 @@
   libxcursor,
   libx11,
   lib,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "urdf-viz";
@@ -28,13 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postPatch = ''
     ln -s ${./Cargo.lock} Cargo.lock
   '';
-  cargoLock =
-    let
-      fixupLockFile = path: (builtins.readFile path);
-    in
-    {
-      lockFileContents = fixupLockFile ./Cargo.lock;
-    };
+  cargoLock.lockFile = ./Cargo.lock;
 
   # Add all buildtime dependencies
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
@@ -60,6 +55,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxi
   ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     description = "Visualizer for URDF and XACRO files";
     homepage = "https://github.com/openrr/urdf-viz";
