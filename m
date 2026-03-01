From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caesura: 0.26.0 -> 0.27.0
Date: Sun, 01 Mar 2026 02:18:28 +0000
Message-ID: <495393.patch.1821e3d97468@nixpkgs.nixlore.dev>
In-Reply-To: <495393@nixpkgs.nixlore.dev>
References: <495393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495393/commits/1821e3d974686f4d7f8885757a28e3015bad719b
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caesura/package.nix | 45 +++++++----------------------
 1 file changed, 11 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/ca/caesura/package.nix b/pkgs/by-name/ca/caesura/package.nix
index bb1ed2b88df5..4c9974d71e39 100644
--- a/pkgs/by-name/ca/caesura/package.nix
+++ b/pkgs/by-name/ca/caesura/package.nix
@@ -3,10 +3,7 @@
   fetchFromGitHub,
   fetchzip,
   rustPlatform,
-  eyed3,
   flac,
-  imagemagick,
-  intermodal,
   lame,
   makeBinaryWrapper,
   sox,
@@ -14,60 +11,40 @@
 }:
 let
   runtimeDeps = [
-    eyed3
     flac
-    intermodal
-    imagemagick
     lame
     sox
   ];
-
-  testSampleContent = fetchzip {
-    url = "https://archive.org/download/tennyson-discography_/Tennyson%20-%20With%20You%20-%20Lay-by.zip";
-    hash = "sha256-/MgnOgn+OSPPg9wkJ32hq+1MXDdW+Qo9MqLtZMLQYBY=";
-    stripRoot = false;
-  };
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "caesura";
-  version = "0.26.0";
+  version = "0.27.0";
 
   src = fetchFromGitHub {
     owner = "RogueOneEcho";
     repo = "caesura";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-atB7IrG9KchFOc1EXChlsqlrZs7mQ9tiXmdw1SptLI0=";
+    hash = "sha256-ArlTXjNYjawlNwUVOjcmM/5+s7Sqj4rkWzdsoyiRRRQ=";
   };
 
-  cargoHash = "sha256-Iz/RYmuCc5XuyktYIN/zDrbyPpRU2eps0yqExPu+5J8=";
+  cargoHash = "sha256-fuEVdQpKsy6vEALKQ50WTkTC7mEB4L6lq2dEp5BQBOs=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
   ];
+  nativeCheckInputs = runtimeDeps;
+
+  env = {
+    CAESURA_NIX = "1";
+  };
 
   postPatch = ''
-    substituteInPlace Cargo.toml \
+    substituteInPlace Cargo.toml crates/*/Cargo.toml \
       --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
   '';
 
-  checkFlags = [
-    # Those test need internet access for its `Source` (i.e: tracker)
-    "--skip=commands::spectrogram::tests::spectrogram_command_tests::spectrogram_command"
-    "--skip=commands::transcode::tests::transcode_command_tests::transcode_command"
-    "--skip=utils::source::tests::source_provider_tests::source_provider"
-  ];
-
   preCheck = ''
-    # From samples/download-sample
-    mkdir samples/content/
-    ln -s ${finalAttrs.passthru.testSampleContent} "samples/content/Tennyson - With You (2014) [Digital] "'{'"16-44.1 Bandcamp"'}'" (FLAC)"
-    # Adapted from .github/workflows/on-push.yml
-    tee config.yml <<EOF
-    announce_url: https://flacsfor.me/YOUR_ANNOUNCE_KEY/announce
-    api_key: YOUR_API_KEY
-    content:
-    - samples/content
-    source: $(mktemp -d)
+    cat > config.yml <<EOF
     verbosity: trace
     EOF
   '';
@@ -78,7 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   passthru = {
-    inherit runtimeDeps testSampleContent;
+    inherit runtimeDeps;
   };
 
   meta = {
