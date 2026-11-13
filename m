From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] whisper-cpp: fix build with llama-cpp 1.0.0
Date: Fri, 13 Nov 2026 12:55:37 +0000
Message-ID: <587662.patch.e51b4d548071@nixpkgs.nixlore.dev>
In-Reply-To: <587662@nixpkgs.nixlore.dev>
References: <587662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587662/commits/e51b4d548071bf6bad5acfabefc7a48df4d65919
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisper-cpp/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
index 02724f0ac7ec..c3e870295177 100644
--- a/pkgs/by-name/wh/whisper-cpp/package.nix
+++ b/pkgs/by-name/wh/whisper-cpp/package.nix
@@ -5,6 +5,7 @@
   git,
   ninja,
   fetchFromGitHub,
+  fetchpatch2,
   SDL2,
   wget,
   which,
@@ -82,7 +83,14 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   # directory of the script, which is not writable due to being
   # inside the nix store. This patch changes the script to download
   # the models to the current directory of where it is being run from.
-  patches = [ ./download-models.patch ];
+  patches = [
+    ./download-models.patch
+    (fetchpatch2 {
+      name = "llama-cpp-1.0.0";
+      url = "https://github.com/ggml-org/whisper.cpp/commit/63ae1b5f55b5d56622b39b3c01a4710feb57d844.patch?full_index=1";
+      hash = "sha256-PBiyGzbd3zBrvKdLed/Y9ZN4MCGzXvd760H+5r2MN4U=";
+    })
+  ];
 
   nativeBuildInputs = [
     cmake
