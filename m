From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchaudio: remove unused ffmpeg dependency
Date: Sat, 28 Feb 2026 23:43:24 +0000
Message-ID: <495355.patch.242a19f42ab6@nixpkgs.nixlore.dev>
In-Reply-To: <495355@nixpkgs.nixlore.dev>
References: <495355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495355/commits/242a19f42ab635e5cc9784cbc5931a866109ddce
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/torchaudio/default.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
index 4f5e02968940..0245755df3e6 100644
--- a/pkgs/development/python-modules/torchaudio/default.nix
+++ b/pkgs/development/python-modules/torchaudio/default.nix
@@ -10,7 +10,6 @@
   ninja,
 
   # buildInputs
-  ffmpeg_6-full,
   pybind11,
   sox,
   torch,
@@ -99,15 +98,6 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
 
   env = {
     TORCH_CUDA_ARCH_LIST = "${lib.concatStringsSep ";" torch.cudaCapabilities}";
-    # https://github.com/pytorch/audio/blob/v2.1.0/docs/source/build.linux.rst#optional-build-torchaudio-with-a-custom-built-ffmpeg
-    FFMPEG_ROOT = symlinkJoin {
-      name = "ffmpeg";
-      paths = [
-        ffmpeg_6-full.bin
-        ffmpeg_6-full.dev
-        ffmpeg_6-full.lib
-      ];
-    };
     BUILD_SOX = 0;
     BUILD_KALDI = 0;
     BUILD_RNNT = 0;
@@ -130,7 +120,6 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   );
 
   buildInputs = [
-    ffmpeg_6-full
     pybind11
     sox
     torch.cxxdev
