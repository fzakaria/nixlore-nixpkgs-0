From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sirius: fix cuda build
Date: Tue, 20 Oct 2026 10:16:58 +0000
Message-ID: <576324.patch.6c94290ccafc@nixpkgs.nixlore.dev>
In-Reply-To: <576324@nixpkgs.nixlore.dev>
References: <576324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576324/commits/6c94290ccafc08b62d3de25c1d9af352fdd35a42
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sirius/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/si/sirius/package.nix b/pkgs/by-name/si/sirius/package.nix
index 6481ed441105..89fefa1c3ac8 100644
--- a/pkgs/by-name/si/sirius/package.nix
+++ b/pkgs/by-name/si/sirius/package.nix
@@ -80,6 +80,12 @@ stdenv.mkDerivation (finalAttrs: {
     # can be found across outputs.
     substituteInPlace cmake/siriusConfig.cmake.in \
       --replace-fail "NO_DEFAULT_PATH" ""
+
+    # src/CMakeLists.txt uses ''${CMAKE_CUDA_ARCHITECTURES} unquoted in
+    # set_target_properties, which breaks when multiple architectures are
+    # set (semicolon-separated list splits into separate arguments).
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail 'CUDA_ARCHITECTURES ''${CMAKE_CUDA_ARCHITECTURES}' 'CUDA_ARCHITECTURES "''${CMAKE_CUDA_ARCHITECTURES}"'
   '';
 
   outputs = [
