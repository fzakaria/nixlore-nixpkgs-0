From: "Dan Lock" <codenil@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cantus: 0.6.8 -> 0.10.0
Date: Wed, 09 Dec 2026 19:33:38 +0000
Message-ID: <599993.patch.c2343bdf83b6@nixpkgs.nixlore.dev>
In-Reply-To: <599993@nixpkgs.nixlore.dev>
References: <599993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599993/commits/c2343bdf83b6023351e0f475101bba2dcb632256
X-GitHub-Login: CodedNil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cantus/package.nix | 59 +++++++++++++++++++++---------
 1 file changed, 41 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ca/cantus/package.nix b/pkgs/by-name/ca/cantus/package.nix
index 104def316ece..322a66843901 100644
--- a/pkgs/by-name/ca/cantus/package.nix
+++ b/pkgs/by-name/ca/cantus/package.nix
@@ -1,49 +1,72 @@
 {
-  fetchFromGitHub,
   lib,
+  fetchFromGitHub,
   rustPlatform,
-  pkg-config,
   autoPatchelfHook,
-  stdenv,
-  wayland,
-  vulkan-loader,
+  aws-lc,
+  cacert,
+  dav1d,
   libxkbcommon,
+  makeBinaryWrapper,
   nix-update-script,
+  pipewire,
+  pkg-config,
+  vulkan-loader,
+  wayland,
+  wireplumber,
+  xdg-utils,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cantus";
-  version = "0.6.8";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "CodedNil";
-    repo = "cantus";
+    repo = "isthmus";
     tag = finalAttrs.version;
-    hash = "sha256-TRqWhoRlinNzLdxODs4bR5IgJR6ELKs4SOOpvtoFNFA=";
+    hash = "sha256-kfSeD/N/ANBBuUpQkhYfT5kNMzNMBc9jLHvKGnzInag=";
   };
 
-  cargoHash = "sha256-YUXEgeZn0UXh34RnCaqLhhK0QSPz3Y8XJuR2oMa4rIU=";
+  cargoHash = "sha256-A03D6tmb0VvmP/f9m62UjEk2d6KkmE67C/1X9RYrLpk=";
+  buildAndTestSubdir = "crates/cantus";
 
   nativeBuildInputs = [
-    pkg-config
     autoPatchelfHook
+    makeBinaryWrapper
+    pkg-config
   ];
 
-  runtimeDependencies = [
+  nativeCheckInputs = [ cacert ];
+
+  buildInputs = [
+    aws-lc
+    dav1d
     libxkbcommon
-    vulkan-loader
     wayland
   ];
 
-  buildInputs = [
-    stdenv.cc.cc.lib
-  ];
+  runtimeDependencies = [ vulkan-loader ];
+
+  postInstall = ''
+    wrapProgram "$out/bin/cantus" --prefix PATH : "${
+      lib.makeBinPath [
+        pipewire
+        wireplumber
+        xdg-utils
+      ]
+    }"
+  '';
 
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Beautiful interactive music widget for Wayland";
-    homepage = "https://github.com/CodedNil/cantus";
-    license = lib.licenses.mit;
+    description = "Interactive music widget for Wayland";
+    homepage = "https://github.com/CodedNil/isthmus/tree/main/crates/cantus";
+    license = with lib.licenses; [ gpl3Plus ];
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      fromSource
+    ];
     mainProgram = "cantus";
     maintainers = with lib.maintainers; [ CodedNil ];
     platforms = lib.platforms.linux;
