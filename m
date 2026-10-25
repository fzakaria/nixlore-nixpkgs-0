From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libspecbleach: 0.3.1 -> 0.4.1
Date: Sun, 25 Oct 2026 20:25:19 +0000
Message-ID: <578969.patch.0a7793407b93@nixpkgs.nixlore.dev>
In-Reply-To: <578969@nixpkgs.nixlore.dev>
References: <578969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578969/commits/0a7793407b93ca94119a00c1da83dabcd8df5ee5
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libspecbleach/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libspecbleach/package.nix b/pkgs/by-name/li/libspecbleach/package.nix
index 4497b84e823d..3c4002c2c115 100644
--- a/pkgs/by-name/li/libspecbleach/package.nix
+++ b/pkgs/by-name/li/libspecbleach/package.nix
@@ -8,7 +8,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libspecbleach";
-  version = "0.3.1";
+  version = "0.4.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -17,9 +17,19 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "lucianodato";
     repo = "libspecbleach";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l8qVSE8ZBb/IWDcN7wJALtOtjnXk6/FqjTi0xI6TlSk=";
+    hash = "sha256-rZdlrsTeVNZ6hzUBe57fWx4NqQYL/MdVUiYmQUDeoJQ=";
   };
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        '"libdir=\''${exec_prefix}/''${CMAKE_INSTALL_LIBDIR}\n"' \
+        '"libdir=''${CMAKE_INSTALL_FULL_LIBDIR}\n"' \
+      --replace-fail \
+        '"includedir=\''${prefix}/''${CMAKE_INSTALL_INCLUDEDIR}\n"' \
+        '"includedir=''${CMAKE_INSTALL_FULL_INCLUDEDIR}\n"'
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -30,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "USE_SYSTEM_FFTW" true)
     (lib.cmakeBool "ENABLE_EXAMPLES" false)
+    (lib.cmakeBool "SPECBLEACH_BUILD_EXTRAS" true)
   ];
 
   meta = {
