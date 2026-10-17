From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] qlcplus: enable uart and gpio plugins on linux
Date: Sat, 17 Oct 2026 08:31:09 +0000
Message-ID: <575180.patch.b3145fa131bb@nixpkgs.nixlore.dev>
In-Reply-To: <575180@nixpkgs.nixlore.dev>
References: <575180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575180/commits/b3145fa131bb13b63802539305ab45d6c1a38c03
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ql/qlcplus/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ql/qlcplus/package.nix b/pkgs/by-name/ql/qlcplus/package.nix
index 2d30aa897a94..eb9eb03cb672 100644
--- a/pkgs/by-name/ql/qlcplus/package.nix
+++ b/pkgs/by-name/ql/qlcplus/package.nix
@@ -14,6 +14,7 @@
   libusb1,
   libsndfile,
   fftw,
+  libgpiod,
 }:
 
 stdenv.mkDerivation rec {
@@ -43,6 +44,7 @@ stdenv.mkDerivation rec {
     libsndfile
     fftw
   ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ libgpiod ]
   ++ (with qt6; [
     qtbase
     qtdeclarative
@@ -68,6 +70,13 @@ stdenv.mkDerivation rec {
     substituteInPlace variables.cmake \
       --replace-fail 'unset(CMAKE_INSTALL_LIBDIR CACHE)' "" \
       --replace-fail 'unset(CMAKE_INSTALL_LIBDIR)' ""
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    # Upstream ships these commented out. They drive DMX over a serial port
+    # (e.g. Raspberry Pi DMX HATs) and take triggers from GPIO pins.
+    substituteInPlace plugins/CMakeLists.txt \
+      --replace-fail '#    add_subdirectory(uart)' 'add_subdirectory(uart)' \
+      --replace-fail '#    add_subdirectory(gpio)' 'add_subdirectory(gpio)'
   '';
 
   cmakeFlags = [
