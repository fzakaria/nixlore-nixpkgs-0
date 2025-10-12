From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xalan-c: fix CMake 4 issues
Date: Sun, 12 Oct 2025 13:43:11 +0000
Message-ID: <451348.patch.a38b1883dac2@nixpkgs.nixlore.dev>
In-Reply-To: <451348@nixpkgs.nixlore.dev>
References: <451348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451348/commits/a38b1883dac276e4837472b0d4adadad4e6c1cdd
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
---
 pkgs/by-name/xa/xalanc/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xa/xalanc/package.nix b/pkgs/by-name/xa/xalanc/package.nix
index 06bd0ba59abf..5a98de1b8b3d 100644
--- a/pkgs/by-name/xa/xalanc/package.nix
+++ b/pkgs/by-name/xa/xalanc/package.nix
@@ -28,6 +28,10 @@ stdenv.mkDerivation {
     ./0001-clang19-gcc15-compat.patch
   ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail 'cmake_minimum_required(VERSION 3.2.0)' 'cmake_minimum_required(VERSION 3.10.0)'
+  '';
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     xercesc
