From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bicgl: fix build with cmake4
Date: Tue, 04 Nov 2025 00:01:26 +0000
Message-ID: <458285.patch.f979e4cd63ed@nixpkgs.nixlore.dev>
In-Reply-To: <458285@nixpkgs.nixlore.dev>
References: <458285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458285/commits/f979e4cd63ed01405331a94b6d27ffff3f16c7b6
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bicgl/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bi/bicgl/package.nix b/pkgs/by-name/bi/bicgl/package.nix
index 7c7327b31c5e..76231816053c 100644
--- a/pkgs/by-name/bi/bicgl/package.nix
+++ b/pkgs/by-name/bi/bicgl/package.nix
@@ -35,6 +35,11 @@ stdenv.mkDerivation rec {
     "-DBICPL_DIR=${bicpl}/lib"
   ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/${owner}/bicgl";
     description = "Brain Imaging Centre graphics library";
