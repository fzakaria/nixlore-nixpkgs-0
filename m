From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] onnxruntime: downgrade unused variable errors to warnings
Date: Mon, 09 Mar 2026 21:57:29 +0000
Message-ID: <498363.patch.2dd8fdba9f95@nixpkgs.nixlore.dev>
In-Reply-To: <498363@nixpkgs.nixlore.dev>
References: <498363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498363/commits/2dd8fdba9f957ebdf23fba19296804b38646712c
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several build failures have appeared as a result of
`-Werror=unused-variable`, which is rather useless to Nixpkgs as a
downstream of onnxruntime. We downgrade them to non-fatal warnings
accordingly.
---
 pkgs/by-name/on/onnxruntime/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 097e54955b37..98dac3dc7dd3 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -253,6 +253,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "ABSL_ENABLE_INSTALL" true)
+    # leads to failing builds, which isn't particularly useful for Nixpkgs
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-error=unused-variable")
     (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
     (lib.cmakeBool "FETCHCONTENT_QUIET" false)
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ABSEIL_CPP" "${abseil-cpp_202407.src}")
