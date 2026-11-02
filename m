From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] universal-android-debloater: 1.2.0 -> 1.3.1
Date: Mon, 02 Nov 2026 20:14:20 +0000
Message-ID: <582392.patch.1ba643e6bea5@nixpkgs.nixlore.dev>
In-Reply-To: <582392@nixpkgs.nixlore.dev>
References: <582392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582392/commits/1ba643e6bea56c9c2684ba65882f893cd2c8a93e
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.1-sol)
---
 .../universal-android-debloater/package.nix   | 38 ++++++++++++++-----
 1 file changed, 28 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/un/universal-android-debloater/package.nix b/pkgs/by-name/un/universal-android-debloater/package.nix
index 3949a23120ce..4f5db2346936 100644
--- a/pkgs/by-name/un/universal-android-debloater/package.nix
+++ b/pkgs/by-name/un/universal-android-debloater/package.nix
@@ -2,16 +2,15 @@
   android-tools,
   clang,
   dbus,
-  expat,
   fetchFromGitHub,
   fontconfig,
   freetype,
   lib,
   stdenv,
+  vulkan-loader,
   libglvnd,
   libxkbcommon,
   makeWrapper,
-  mold,
   nix-update-script,
   pkg-config,
   rustPlatform,
@@ -25,26 +24,39 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "universal-android-debloater";
-  version = "1.2.0";
+  version = "1.3.1";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Universal-Debloater-Alliance";
     repo = "universal-android-debloater-next-generation";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TGelOjwqTzYShZxXyPTTfkjAreFmZmrCF7jtp1UAfDw=";
+    hash = "sha256-Gymqdult2MUwFMF3qQ4nwRd+aLEGGLLG60NOqR/VI7E=";
   };
 
-  cargoHash = "sha256-RutiCWTkXnF7W86SnXRs+vI7dELrbdZXI62J8suZv5g=";
+  cargoHash = "sha256-sqbUuQV15KrwLg8QrcVxs1ejvRW9x6nYT+Q61tqpgIE=";
+
+  cargoBuildFlags = [ "--package=uad-gui" ];
+  cargoTestFlags = [
+    "--package=uad-gui"
+    "--package=uad-core"
+  ];
+
+  # Application updates are managed by Nix.
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "wgpu"
+    "img"
+  ];
 
   buildInputs = [
-    expat
     fontconfig
     freetype
   ];
 
   nativeBuildInputs = [
     makeWrapper
-    mold
     pkg-config
   ];
 
@@ -67,7 +79,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
           libxi
           libxrandr
         ]
-        ++ lib.optionals stdenv.hostPlatform.isLinux [ wayland ]
+        ++ lib.optionals stdenv.hostPlatform.isLinux [
+          vulkan-loader
+          wayland
+        ]
       )
     } --suffix PATH : ${lib.makeBinPath [ android-tools ]}
   '';
@@ -76,11 +91,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     changelog = "https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation/releases/tag/v${finalAttrs.version}";
-    description = "Tool to debloat non-rooted Android devices";
+    description = "Graphical tool to debloat non-rooted Android devices";
     homepage = "https://github.com/Universal-Debloater-Alliance/universal-android-debloater-next-generation";
     license = lib.licenses.gpl3Only;
     mainProgram = "uad-ng";
-    maintainers = with lib.maintainers; [ lavafroth ];
+    maintainers = with lib.maintainers; [
+      lavafroth
+      iamanaws
+    ];
     platforms = with lib.platforms; linux ++ darwin;
   };
 })
