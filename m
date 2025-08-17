From: "Rhys-T" <108157737+Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisper-cpp: fix builds with vulkanSupport
Date: Sun, 17 Aug 2025 03:11:51 +0000
Message-ID: <434368.patch.12a442172323@nixpkgs.nixlore.dev>
In-Reply-To: <434368@nixpkgs.nixlore.dev>
References: <434368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434368/commits/12a4421723232f78596a3abae0587e6cbe41bb22
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

whisper-cpp's copy of the ggml library needs the same bfloat16 patch as
llama-cpp's to build correctly with Vulkan enabled.
---
 pkgs/by-name/wh/whisper-cpp/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
index b0aedd9ec344..8f013f115340 100644
--- a/pkgs/by-name/wh/whisper-cpp/package.nix
+++ b/pkgs/by-name/wh/whisper-cpp/package.nix
@@ -86,7 +86,12 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   # directory of the script, which is not writable due to being
   # inside the nix store. This patch changes the script to download
   # the models to the current directory of where it is being run from.
-  patches = [ ./download-models.patch ];
+  patches = [
+    ./download-models.patch
+  ]
+  # whisper-cpp's copy of the ggml library needs the same bfloat16 patch
+  # as llama-cpp's to build correctly with Vulkan enabled.
+  ++ lib.optionals vulkanSupport [ ../../ll/llama-cpp/disable_bfloat16.patch ];
 
   postPatch = ''
     for target in examples/{bench,command,cli,quantize,server,stream,talk-llama}/CMakeLists.txt; do
