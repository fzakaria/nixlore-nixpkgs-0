From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webos.novacmd: fix build with gcc 15
Date: Tue, 12 May 2026 22:34:25 +0000
Message-ID: <519566.patch.e0015b06ae46@nixpkgs.nixlore.dev>
In-Reply-To: <519566@nixpkgs.nixlore.dev>
References: <519566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519566/commits/e0015b06ae46e6b42aed3fad778681df4e1af1f2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/webos/novacomd.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/mobile/webos/novacomd.nix b/pkgs/development/mobile/webos/novacomd.nix
index b36b8b57426d..781efe73c6b1 100644
--- a/pkgs/development/mobile/webos/novacomd.nix
+++ b/pkgs/development/mobile/webos/novacomd.nix
@@ -52,6 +52,11 @@ stdenv.mkDerivation rec {
   postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace-fail "cmake_minimum_required(VERSION 2.8.7)" "cmake_minimum_required(VERSION 3.10)"
+
+    # Fix build with newer C standards
+    substituteInPlace include/platform.h \
+      --replace-fail "typedef int bool;" ""
+
   '';
 
   meta = {
