From: =?utf-8?q?Johannes_R=C3=B6hl?= <joroehl@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] vkd3d-proton: use ucrt and build type release
Date: Tue, 14 Jul 2026 13:21:22 +0000
Message-ID: <541792.patch.67af498af7a8@nixpkgs.nixlore.dev>
In-Reply-To: <541792@nixpkgs.nixlore.dev>
References: <541792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541792/commits/67af498af7a862eea8e30857d8ac03b2b71fdd36
X-GitHub-Login: Borgvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vk/vkd3d-proton/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vk/vkd3d-proton/package.nix b/pkgs/by-name/vk/vkd3d-proton/package.nix
index ae38888f81f1..2fe778efb1c2 100644
--- a/pkgs/by-name/vk/vkd3d-proton/package.nix
+++ b/pkgs/by-name/vk/vkd3d-proton/package.nix
@@ -12,7 +12,7 @@
 let
   sources = callPackage ./sources.nix { };
 
-  mingw64 = pkgsCross.mingw-msvcrt-x86_64;
+  mingw64 = pkgsCross.mingw-ucrt-x86_64;
 
   mkVkd3dProton =
     stdenv':
@@ -38,6 +38,8 @@ let
 
       strictDeps = true;
 
+      mesonBuildType = "release";
+
       postPatch = ''
         substituteInPlace meson.build \
           --replace-fail "vkd3d_build = vcs_tag(" \
