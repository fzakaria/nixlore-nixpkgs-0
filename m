From: "James" <author@5smiths.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updated En Croissant package to latest version, updated dependencies to use webkit 4.1 as 4.0 dropped.
Date: Fri, 28 Nov 2025 18:19:18 +0000
Message-ID: <466013.patch.e82dc318a6fe@nixpkgs.nixlore.dev>
In-Reply-To: <466013@nixpkgs.nixlore.dev>
References: <466013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466013/commits/e82dc318a6feadf33a1cabd8acd9fab6bbb093e7
X-GitHub-Login: jazmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/en-croissant/package.nix | 28 ++++++++++++++----------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/en/en-croissant/package.nix b/pkgs/by-name/en/en-croissant/package.nix
index 86772e48dd58..470d8e779e25 100644
--- a/pkgs/by-name/en/en-croissant/package.nix
+++ b/pkgs/by-name/en/en-croissant/package.nix
@@ -6,44 +6,50 @@
 
   pnpm_9,
   nodejs,
-  cargo-tauri_1,
+  cargo-tauri,
   pkg-config,
   wrapGAppsHook3,
   makeBinaryWrapper,
 
   openssl,
-  libsoup_2_4,
-  # webkitgtk_4_0,
+  libsoup_3,
+  webkitgtk_4_1,
   gst_all_1,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "en-croissant";
-  version = "0.11.1";
+  version = "0.12.1";
 
   src = fetchFromGitHub {
     owner = "franciscoBSalgueiro";
     repo = "en-croissant";
     tag = "v${version}";
-    hash = "sha256-EiGML3oFCJR4TZkd+FekUrJwCYe/nGdWD9mAtKKtITQ=";
+    hash = "sha256-xSd16F3+h29g/AW3VVj9oyLWxKP8J9Y/ckULWSvmkcA=";
   };
 
   pnpmDeps = pnpm_9.fetchDeps {
     inherit pname version src;
     fetcherVersion = 1;
-    hash = "sha256-hvWXSegUWJvwCU5NLb2vqnl+FIWpCLxw96s9NUIgJTI=";
+    hash = "sha256-6qR1I1BFkzjUIRkYZn0ieOUxSMB/LTr2/rABB/nnQOA=";
   };
 
   cargoRoot = "src-tauri";
 
-  cargoHash = "sha256-6cBGOdJ7jz+mOl2EEXxoLNeX9meW+ybQxAxnnHAplIc=";
+  cargoHash = "sha256-tJ2Fsb/0wtSlvx/Z2khf/gQk4Ib24j4EzNjPL5shqAU=";
 
   buildAndTestSubdir = cargoRoot;
 
+  postPatch = ''
+    # Disable updater artifact creation in the Tauri configuration
+    substituteInPlace src-tauri/tauri.conf.json \
+      --replace-fail '"createUpdaterArtifacts": "v1Compatible"' '"createUpdaterArtifacts": false'
+  '';
+
   nativeBuildInputs = [
     pnpm_9.configHook
     nodejs
-    cargo-tauri_1.hook
+    cargo-tauri.hook
     pkg-config
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook3 ]
@@ -51,8 +57,8 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     openssl
-    libsoup_2_4
-    # webkitgtk_4_0
+    libsoup_3
+    webkitgtk_4_1
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-bad
@@ -66,8 +72,6 @@ rustPlatform.buildRustPackage rec {
   '';
 
   meta = {
-    # webkitgtk_4_0 was removed
-    broken = true;
     description = "Ultimate Chess Toolkit";
     homepage = "https://github.com/franciscoBSalgueiro/en-croissant/";
     license = lib.licenses.gpl3Only;
