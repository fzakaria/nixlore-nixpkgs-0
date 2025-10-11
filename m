From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipper: fix build with CMake 4.0
Date: Sat, 11 Oct 2025 20:43:52 +0000
Message-ID: <451117.patch.ec8a6e174584@nixpkgs.nixlore.dev>
In-Reply-To: <451117@nixpkgs.nixlore.dev>
References: <451117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451117/commits/ec8a6e1745845e4aab75655e8bc75d7ef87e0ab8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clipper/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/cl/clipper/package.nix b/pkgs/by-name/cl/clipper/package.nix
index e9297156cf12..e0eeab13630d 100644
--- a/pkgs/by-name/cl/clipper/package.nix
+++ b/pkgs/by-name/cl/clipper/package.nix
@@ -17,6 +17,11 @@ stdenv.mkDerivation rec {
 
   sourceRoot = "cpp";
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "CMAKE_MINIMUM_REQUIRED(VERSION 2.6.0)" "CMAKE_MINIMUM_REQUIRED(VERSION 3.10.0)"
+  '';
+
   nativeBuildInputs = [
     cmake
     ninja
