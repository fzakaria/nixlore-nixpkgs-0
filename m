From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speech-to-phrase: raise c++ pin
Date: Sat, 03 Oct 2026 19:15:44 +0000
Message-ID: <569931.patch.0a10f3ec91a8@nixpkgs.nixlore.dev>
In-Reply-To: <569931@nixpkgs.nixlore.dev>
References: <569931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569931/commits/0a10f3ec91a8c02f6f5ef589c02dd0084a58f71f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speech-to-phrase/stt-onlyprobs.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sp/speech-to-phrase/stt-onlyprobs.nix b/pkgs/by-name/sp/speech-to-phrase/stt-onlyprobs.nix
index 524d13440df5..5d4494f17b22 100644
--- a/pkgs/by-name/sp/speech-to-phrase/stt-onlyprobs.nix
+++ b/pkgs/by-name/sp/speech-to-phrase/stt-onlyprobs.nix
@@ -98,6 +98,10 @@ stdenv.mkDerivation {
     chmod -R +w ../../../eigen ../tensorflow
 
     sed -e '1i #include <cstdint>' -i alphabet.cc ../tensorflow/tensorflow/lite/kernels/internal/spectrogram.cc
+
+    # Remove tflite's C++ pin, as abseil-cpp requires at least 17
+    substituteInPlace ../tensorflow/tensorflow/lite/CMakeLists.txt \
+      --replace-fail 'set(CMAKE_CXX_STANDARD 14)' 'set(CMAKE_CXX_STANDARD 17)'
   '';
 
   nativeBuildInputs = [ cmake ];
