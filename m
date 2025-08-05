From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] doxygen: devendor `fmt`
Date: Tue, 05 Aug 2025 17:17:53 +0000
Message-ID: <431227.patch.1d57f82c4c77@nixpkgs.nixlore.dev>
In-Reply-To: <431227@nixpkgs.nixlore.dev>
References: <431227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431227/commits/1d57f82c4c77d5000bade9d7583d6ba3e611a672
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This already has to match the system version, because `spdlog` pulls
it in.
---
 pkgs/development/tools/documentation/doxygen/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/documentation/doxygen/default.nix b/pkgs/development/tools/documentation/doxygen/default.nix
index 0bf02da22143..801e6592d030 100644
--- a/pkgs/development/tools/documentation/doxygen/default.nix
+++ b/pkgs/development/tools/documentation/doxygen/default.nix
@@ -9,6 +9,7 @@
   qt5,
   libiconv,
   spdlog,
+  fmt,
   sqlite,
 }:
 
@@ -41,6 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libiconv
     spdlog
+    fmt
     sqlite
   ]
   ++ lib.optionals (qt5 != null) (
@@ -53,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-Duse_sys_spdlog=ON"
+    "-Duse_sys_fmt=ON"
     "-Duse_sys_sqlite3=ON"
   ]
   ++ lib.optional (qt5 != null) "-Dbuild_wizard=YES";
