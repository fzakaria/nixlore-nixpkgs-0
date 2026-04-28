From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] blender: lift dep out of both sides of conditional
Date: Tue, 28 Apr 2026 02:44:57 +0000
Message-ID: <514294.patch.abdb14b5cf4c@nixpkgs.nixlore.dev>
In-Reply-To: <514294@nixpkgs.nixlore.dev>
References: <514294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514294/commits/abdb14b5cf4ca9414635a201f6b5c27ae915f588
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blender/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index d15576e850e6..bcd666a9bbdb 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -281,6 +281,7 @@ stdenv'.mkDerivation (finalAttrs: {
     (opensubdiv.override { inherit cudaSupport; })
     onetbb
     openvdb
+    openxr-loader
     potrace
     pugixml
     python3
@@ -304,7 +305,6 @@ stdenv'.mkDerivation (finalAttrs: {
         libxrender
         libxxf86vm
         openal
-        openxr-loader
       ]
     else
       [
@@ -314,7 +314,6 @@ stdenv'.mkDerivation (finalAttrs: {
         apple-sdk_15
         brotli
         llvmPackages.openmp
-        openxr-loader
       ]
   )
   ++ lib.optionals stdenv.hostPlatform.isAarch64 [ sse2neon ]
