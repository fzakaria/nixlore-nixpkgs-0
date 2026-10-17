From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] qlcplus: 5.2.2 -> 5.3.0
Date: Sat, 17 Oct 2026 08:31:08 +0000
Message-ID: <575180.patch.85a18a2e24e7@nixpkgs.nixlore.dev>
In-Reply-To: <575180@nixpkgs.nixlore.dev>
References: <575180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575180/commits/85a18a2e24e7db2e2f32aa7e189891e166997da7
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ql/qlcplus/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ql/qlcplus/package.nix b/pkgs/by-name/ql/qlcplus/package.nix
index 64dd6a6cf2c2..2d30aa897a94 100644
--- a/pkgs/by-name/ql/qlcplus/package.nix
+++ b/pkgs/by-name/ql/qlcplus/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "qlcplus";
-  version = "5.2.2";
+  version = "5.3.0";
 
   src = fetchFromGitHub {
     owner = "mcallegari";
     repo = "qlcplus";
     rev = "QLC+_${version}";
-    hash = "sha256-e8KyuCnzTUz/f6cfT7LyUQ9snaFBnE5WTc4FP7jhdRY=";
+    hash = "sha256-55Jy4t60Lc6YOGko6fW/pUjS5uAiNhVDn4bm8LBWkzI=";
   };
 
   nativeBuildInputs = [
@@ -62,6 +62,12 @@ stdenv.mkDerivation rec {
 
     # Drop hardcoded "/usr" prefix so files install to $out instead of $out/usr
     substituteInPlace variables.cmake --replace-fail 'set(INSTALLROOT "/usr")' 'set(INSTALLROOT "")'
+
+    # Keep our CMAKE_INSTALL_LIBDIR instead of recomputing it, which picks lib64
+    # and leaves the binary unable to find libqlcplusengine5.so
+    substituteInPlace variables.cmake \
+      --replace-fail 'unset(CMAKE_INSTALL_LIBDIR CACHE)' "" \
+      --replace-fail 'unset(CMAKE_INSTALL_LIBDIR)' ""
   '';
 
   cmakeFlags = [
