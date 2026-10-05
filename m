From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openvino-genai: fix build with GCC 16
Date: Mon, 05 Oct 2026 05:46:45 +0000
Message-ID: <570391.patch.80b64783afa7@nixpkgs.nixlore.dev>
In-Reply-To: <570391@nixpkgs.nixlore.dev>
References: <570391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570391/commits/80b64783afa71bb4306058efd614ebd9a20e5870
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 16 defaults to C++20, but openvino-genai only declares cxx_std_17 as a
minimum in CMake, so it is built as C++20 and breaks in C++20-only ways:
BorrowedLinearAttentionRowsGuard has deleted copy operations and is no
longer an aggregate, and u8"..." literals are now const char8_t[].

Pin CMAKE_CXX_STANDARD=17, the standard OpenVINO itself uses and the one
these sources support. Upstream's openvinotoolkit/openvino.genai#4531 only
addresses the first of these, and the 2026.4.1.0 sources do not change any
of it.

Assisted-by: OpenCode (DeepSeek V4.1 Flash)
---
 pkgs/by-name/op/openvino-genai/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/op/openvino-genai/package.nix b/pkgs/by-name/op/openvino-genai/package.nix
index d2dc39a3bcf7..d3d24356063d 100644
--- a/pkgs/by-name/op/openvino-genai/package.nix
+++ b/pkgs/by-name/op/openvino-genai/package.nix
@@ -104,6 +104,10 @@ stdenv.mkDerivation (finalAttrs: {
     (cmakeFeature "Python3_EXECUTABLE" "${python.interpreter}")
     (cmakeFeature "OpenVINO_DIR" "${openvino}/runtime/cmake")
 
+    # OpenVINO and its consumers target C++17. GCC 16 defaults to C++20, which
+    # breaks this code with C++20-only changes; pin the standard to match upstream.
+    (cmakeFeature "CMAKE_CXX_STANDARD" "17")
+
     # Normalise install destinations to the standard Nix layout.
     (cmakeFeature "ARCHIVE_DESTINATION" "lib")
     (cmakeFeature "LIBRARY_DESTINATION" "lib")
