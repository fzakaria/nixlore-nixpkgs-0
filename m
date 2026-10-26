From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gram: use `gitMinimal` in place of `git`, reorganise attributes
Date: Mon, 26 Oct 2026 19:52:15 +0000
Message-ID: <579367.patch.53e64ab8a896@nixpkgs.nixlore.dev>
In-Reply-To: <579367@nixpkgs.nixlore.dev>
References: <579367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579367/commits/53e64ab8a896e7df7dd89902a6adbf36e2256c68
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gram/package.nix | 31 +++++++++++++++----------------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/gr/gram/package.nix b/pkgs/by-name/gr/gram/package.nix
index 151c26771139..f9a67367a9a8 100644
--- a/pkgs/by-name/gr/gram/package.nix
+++ b/pkgs/by-name/gr/gram/package.nix
@@ -20,7 +20,7 @@
   nix-update-script,
   versionCheckHook,
   cargo-bundle,
-  git,
+  gitMinimal,
   testers,
   writableTmpDirAsHomeHook,
 
@@ -31,16 +31,7 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gram";
   version = "3.4.1";
-
-  outputs = [
-    "out"
-  ]
-  ++ lib.optionals buildRemoteServer [
-    "remote_server"
-  ]
-  ++ lib.optionals buildExtensionCli [
-    "extension_cli"
-  ];
+  __structuredAttrs = true;
 
   src = fetchFromCodeberg {
     owner = "GramEditor";
@@ -51,7 +42,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-0sTtUSCtjvdJPkpzNgd4Rk0g7Fn3w8uttfuEtl53kbQ=";
 
-  __structuredAttrs = true;
+  outputs = [
+    "out"
+  ]
+  ++ lib.optionals buildRemoteServer [
+    "remote_server"
+  ]
+  ++ lib.optionals buildExtensionCli [
+    "extension_cli"
+  ];
 
   nativeBuildInputs = [
     cmake
@@ -63,8 +62,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rustPlatform.bindgenHook
   ];
 
-  dontUseCmakeConfigure = true;
-
   buildInputs = [
     openssl
     sqlite
@@ -77,9 +74,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxkbcommon
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    git
+    gitMinimal
   ];
 
+  dontUseCmakeConfigure = true;
+
   cargoBuildFlags = [
     "--package=gram"
     "--package=cli"
@@ -128,7 +127,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     mkdir -p $out/Applications $out/bin
     # Gram expects git next to its own binary
-    ln -s ${lib.getExe git} $app_path/Contents/MacOS/git
+    ln -s ${lib.getExe gitMinimal} $app_path/Contents/MacOS/git
     mv $release_target/cli $app_path/Contents/MacOS/cli
     mv $app_path $out/Applications/
 
