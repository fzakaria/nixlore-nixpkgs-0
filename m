From: "bob" <tugirasles@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify-player: 0.23.0 -> 0.24.0
Date: Thu, 09 Jul 2026 19:13:10 +0000
Message-ID: <540087.patch.3a97957e7bea@nixpkgs.nixlore.dev>
In-Reply-To: <540087@nixpkgs.nixlore.dev>
References: <540087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540087/commits/3a97957e7bea818b8ed7d8054cf260d9157e52f9
X-GitHub-Login: wnguyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify-player/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sp/spotify-player/package.nix b/pkgs/by-name/sp/spotify-player/package.nix
index c1497f3bcee9..04f271d520a9 100644
--- a/pkgs/by-name/sp/spotify-player/package.nix
+++ b/pkgs/by-name/sp/spotify-player/package.nix
@@ -30,6 +30,7 @@
   withFuzzy ? true,
   stdenv,
   makeBinaryWrapper,
+  lld,
 
   # passthru
   nix-update-script,
@@ -49,16 +50,16 @@ assert lib.assertOneOf "withAudioBackend" withAudioBackend [
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spotify-player";
-  version = "0.23.0";
+  version = "0.24.0";
 
   src = fetchFromGitHub {
     owner = "aome510";
     repo = "spotify-player";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LjQGCE4xbD3+k78827u346/qhC6D8vrhyUq6c+8eWSw=";
+    hash = "sha256-SxzQdQOg+KS6jXJNifVkehR91g6gTHBYgyxfXx9WWI8=";
   };
 
-  cargoHash = "sha256-mD1UJn3LjX88Ht6QUpPO9lu9WiCec5+qUphtLoCjiXg=";
+  cargoHash = "sha256-TmGdJXKOsTL9HVyEEe3PtiLMSDJV/TRokRBVAUdHL7I=";
 
   nativeBuildInputs = [
     pkg-config
@@ -67,9 +68,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellFiles
     # Tries to access $HOME when installing shell files, and on Darwin
     writableTmpDirAsHomeHook
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     makeBinaryWrapper
+    lld
   ];
 
   buildInputs = [
@@ -95,6 +96,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gst_all_1.gst-plugins-good
   ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_CFLAGS_LINK = "-fuse-ld=lld";
+  };
+
   buildNoDefaultFeatures = true;
 
   buildFeatures =
