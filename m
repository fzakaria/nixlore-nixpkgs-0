From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voicevox-core: enable structuredAttrs
Date: Mon, 02 Nov 2026 23:34:30 +0000
Message-ID: <582465.patch.6b74b8641dcc@nixpkgs.nixlore.dev>
In-Reply-To: <582465@nixpkgs.nixlore.dev>
References: <582465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582465/commits/6b74b8641dcccd7474f27e73c5f726e2b8b6c970
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voicevox-core/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vo/voicevox-core/package.nix b/pkgs/by-name/vo/voicevox-core/package.nix
index 424e95571834..8e65afb8f303 100644
--- a/pkgs/by-name/vo/voicevox-core/package.nix
+++ b/pkgs/by-name/vo/voicevox-core/package.nix
@@ -27,6 +27,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.16.2";
   passthru.modelVersion = "0.16.4";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "VOICEVOX";
     repo = "voicevox_core";
@@ -43,7 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     patch -d $cargoDepsCopy/*/open_jtalk-sys-* -p1 < ./openjtalk.patch
   '';
 
-  cargoBuildFlags = [ "-p voicevox_core_c_api" ];
+  cargoBuildFlags = [ "--package=voicevox_core_c_api" ];
 
   # don't link onnxruntime directly
   buildFeatures = [ "load-onnxruntime" ];
