From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] voicevox-core: update modelVersion 0.16.1 -> 0.16.3
Date: Mon, 05 Jan 2026 15:40:29 +0000
Message-ID: <477191.patch.5b755fd06f84@nixpkgs.nixlore.dev>
In-Reply-To: <477191@nixpkgs.nixlore.dev>
References: <477191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477191/commits/5b755fd06f84c1f60b419babaef6a91d2255b6fd
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voicevox-core/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vo/voicevox-core/package.nix b/pkgs/by-name/vo/voicevox-core/package.nix
index 10e99f0c29d8..3b43aeba66d8 100644
--- a/pkgs/by-name/vo/voicevox-core/package.nix
+++ b/pkgs/by-name/vo/voicevox-core/package.nix
@@ -21,8 +21,11 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "voicevox-core";
+
+  # Update only together with voicevox and voicevox-engine
+  # nixpkgs-update: no auto update
   version = "0.16.2";
-  modelVersion = "0.16.1";
+  passthru.modelVersion = "0.16.3";
 
   src = fetchFromGitHub {
     owner = "VOICEVOX";
@@ -61,13 +64,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru.models = stdenv.mkDerivation {
     pname = "voicevox-models";
-    version = finalAttrs.modelVersion;
+    version = finalAttrs.passthru.modelVersion;
 
     src = fetchFromGitHub {
       owner = "VOICEVOX";
       repo = "voicevox_vvm";
-      tag = finalAttrs.modelVersion;
-      hash = "sha256-OY+xuvNjgmH/bxhL61XJZ3JVOxyec6kifkoGD4eN7HA=";
+      tag = finalAttrs.passthru.modelVersion;
+      hash = "sha256-VqSNEHJV/g9R+4XknRGi/s4C7/uXEGCK5/NC2XwiPcI=";
     };
 
     nativeBuildInputs = [ python3 ];
@@ -77,6 +80,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
       # convert multipart zip archive into single file
       python scripts/merge_vvm.py
+
+      # Exclude VOICEVOX Nemo models similar to upstream's CI, as voicevox-engine doesn't use them
+      rm vvms/n*
+
       mkdir -p "$out"
       cp vvms/* "$out"
 
