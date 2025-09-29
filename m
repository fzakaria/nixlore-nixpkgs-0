From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] sqlitebrowser: fix build with cmake 4
Date: Mon, 29 Sep 2025 08:39:40 +0000
Message-ID: <447115.patch.826c0380c695@nixpkgs.nixlore.dev>
In-Reply-To: <447115@nixpkgs.nixlore.dev>
References: <447115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447115/commits/826c0380c695d97cbb89e43b0247281ca2108fe0
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlitebrowser/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sq/sqlitebrowser/package.nix b/pkgs/by-name/sq/sqlitebrowser/package.nix
index 4318bc279d81..d11c3b469bd2 100644
--- a/pkgs/by-name/sq/sqlitebrowser/package.nix
+++ b/pkgs/by-name/sq/sqlitebrowser/package.nix
@@ -28,6 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace-fail '"Unknown"' '"${finalAttrs.src.rev}"'
+  ''
+  # Fix build with CMake 4
+  # Will be part of the Qt6 port
+  # Note: The vendored version of qhexedit is incompatible with our qhexedit2: https://github.com/sqlitebrowser/sqlitebrowser/issues/1808
+  + ''
+    substituteInPlace libs/qhexedit/CMakeLists.txt \
+      --replace-fail 'cmake_minimum_required(VERSION 2.8.12.2)' 'cmake_minimum_required(VERSION 3.16)'
   '';
 
   buildInputs = [
