From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voicevox-core.onnxruntime: use `mkLicense`
Date: Wed, 11 Nov 2026 18:22:09 +0000
Message-ID: <586839.patch.8db61f83b1ec@nixpkgs.nixlore.dev>
In-Reply-To: <586839@nixpkgs.nixlore.dev>
References: <586839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586839/commits/8db61f83b1ecde182d209c53b33a41f12704ccc3
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voicevox-core/onnxruntime.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vo/voicevox-core/onnxruntime.nix b/pkgs/by-name/vo/voicevox-core/onnxruntime.nix
index 8e1820f467c6..27fa85af25cf 100644
--- a/pkgs/by-name/vo/voicevox-core/onnxruntime.nix
+++ b/pkgs/by-name/vo/voicevox-core/onnxruntime.nix
@@ -52,12 +52,13 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     license = with lib.licenses; [
       mit
-      {
-        name = "VOICEVOX ONNX Runtime Terms of Use";
+      (mkLicense {
+        shortName = "voicevox-onnx";
+        fullName = "VOICEVOX ONNX Runtime Terms of Use";
         url = "https://github.com/VOICEVOX/voicevox_resource/blob/main/onnxruntime/README.md";
         free = false;
         redistributable = true;
-      }
+      })
     ];
     maintainers = with lib.maintainers; [
       tomasajt
