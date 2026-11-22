From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitify: 7.10.0 -> 8.2.0
Date: Sun, 22 Nov 2026 00:48:10 +0000
Message-ID: <591535.patch.61e3d8162f20@nixpkgs.nixlore.dev>
In-Reply-To: <591535@nixpkgs.nixlore.dev>
References: <591535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591535/commits/61e3d8162f20a335da4e097aea10ba1fe70ba6a8
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates gitify.
https://github.com/gitify-app/gitify/releases/tag/v8.2.0

Also fixes the problem of codesigning on darwin platforms. The changes
were inspired by `element-desktop` and `drawio`.

Assisted-By: pi (gpt-6.2-sol)
---
 pkgs/by-name/gi/gitify/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/gitify/package.nix b/pkgs/by-name/gi/gitify/package.nix
index 3f3e29af5f89..380b5d67c3d4 100644
--- a/pkgs/by-name/gi/gitify/package.nix
+++ b/pkgs/by-name/gi/gitify/package.nix
@@ -12,6 +12,7 @@
   imagemagick,
   makeWrapper,
   cacert,
+  darwin,
   nix-update-script,
 }:
 let
@@ -21,13 +22,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gitify";
-  version = "7.10.0";
+  version = "8.2.0";
 
   src = fetchFromGitHub {
     owner = "gitify-app";
     repo = "gitify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bvh79v4N4LHmfVVjeSEVklF6c/r6MOakliK4OIaxyu8=";
+    hash = "sha256-KzirrOKuJHMVsNCC3J3YKjRE4H7gtSelPrnnzxntLM0=";
   };
 
   nativeBuildInputs = [
@@ -38,6 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
     imagemagick
     makeWrapper
     cacert
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.autoSignDarwinBinariesHook
   ];
 
   strictDeps = true;
@@ -47,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-1TorCd8NVShDm/dz2RpopwpxslWW05bGwSPvN/PHN3I=";
+    hash = "sha256-ShMuQ4GG0MAhHrk4YhLC2EMziWIKkZaYjuAaajZWURk=";
   };
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
@@ -68,6 +72,11 @@ stdenv.mkDerivation (finalAttrs: {
     # Disable auto-updater; updates are handled via nixpkgs.
     substituteInPlace src/main/updater.ts \
       --replace-fail "if (!this.menubar.app.isPackaged)" "if (true)"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Keep the fuse changes, but sign in fixup instead of calling codesign in the sandbox.
+    substituteInPlace electron-builder.js \
+      --replace-fail 'resetAdHocDarwinSignature: true' 'resetAdHocDarwinSignature: false'
   '';
 
   buildPhase = ''
@@ -95,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
         ''
           mkdir -p $out/Applications
           cp -r dist/mac*/Gitify.app $out/Applications
-          makeWrapper $out/Applications/Gitify.app/Contents/MacOS/gitify $out/bin/gitify
+          makeWrapper $out/Applications/Gitify.app/Contents/MacOS/Gitify $out/bin/gitify
         ''
       else
         ''
