From: "Michael Bryniarski" <michael.bryniarski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ktx-tools: fix build with GCC 16
Date: Thu, 01 Oct 2026 03:53:13 +0000
Message-ID: <568874.patch.9157ca6c0d8b@nixpkgs.nixlore.dev>
In-Reply-To: <568874@nixpkgs.nixlore.dev>
References: <568874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568874/commits/9157ca6c0d8b883d391ecbb977c67571c8430e2f
X-GitHub-Login: northbymidwest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 16 defaults to gnu++20, which 4.4.2's fmt usage does not compile
under. Pin C++17 until 5.0.0 is released. See
https://github.com/KhronosGroup/KTX-Software/issues/1172.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/kt/ktx-tools/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/kt/ktx-tools/package.nix b/pkgs/by-name/kt/ktx-tools/package.nix
index b3bc46692173..f6f686875c23 100644
--- a/pkgs/by-name/kt/ktx-tools/package.nix
+++ b/pkgs/by-name/kt/ktx-tools/package.nix
@@ -29,7 +29,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeBuildType = "RelWithDebInfo";
 
-  cmakeFlags = [ "-DKTX_FEATURE_DOC=ON" ];
+  cmakeFlags = [
+    "-DKTX_FEATURE_DOC=ON"
+    # 4.4.x does not build with GCC 16's default of gnu++20; fixed upstream in 5.0.0
+    # https://github.com/KhronosGroup/KTX-Software/issues/1172
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17")
+  ];
 
   postPatch = ''
     patchShebangs .
