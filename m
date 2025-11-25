From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] katago: patch outdated TensorRT version detection
Date: Tue, 25 Nov 2025 14:28:59 +0000
Message-ID: <464947.patch.36fada3a6716@nixpkgs.nixlore.dev>
In-Reply-To: <464947@nixpkgs.nixlore.dev>
References: <464947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464947/commits/36fada3a6716c948ce7a5ace4d8b6f7021b01296
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/by-name/ka/katago/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ka/katago/package.nix b/pkgs/by-name/ka/katago/package.nix
index d580be37282d..7bc1f7f30024 100644
--- a/pkgs/by-name/ka/katago/package.nix
+++ b/pkgs/by-name/ka/katago/package.nix
@@ -61,6 +61,17 @@ stdenv'.mkDerivation rec {
     makeWrapper
   ];
 
+  # Included from release 1.16.2:
+  # https://github.com/lightvector/KataGo/commit/9030f72d152da42c1dd03590aa5116993ea842f6
+  # Doesn't apply cleanly as a patch so doing a quick replacement to the same effect.
+  prePatch = lib.optionalString (backend == "tensorrt") ''
+    nixLog "patching $PWD/cpp/CMakeLists.txt to work around outdated TensorRT version detection"
+    substituteInPlace "$PWD/cpp/CMakeLists.txt" \
+      --replace-fail \
+        'if(TENSORRT_VERSION VERSION_LESS 8.5)' \
+        'if(NOT TENSORRT_VERSION STREQUAL ".." AND TENSORRT_VERSION VERSION_LESS 8.5)'
+  '';
+
   buildInputs = [
     libzip
     boost
