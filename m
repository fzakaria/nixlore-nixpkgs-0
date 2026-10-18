From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _3proxy: switch to cmake
Date: Sun, 18 Oct 2026 11:38:27 +0000
Message-ID: <575575.patch.0825c3ec70c0@nixpkgs.nixlore.dev>
In-Reply-To: <575575@nixpkgs.nixlore.dev>
References: <575575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575575/commits/0825c3ec70c07b16a3c65cbd9daecf0b6f47be9b
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_3proxy/package.nix | 41 +++++++++++++----------------
 1 file changed, 19 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/_3/_3proxy/package.nix b/pkgs/by-name/_3/_3proxy/package.nix
index 35a53efdaa13..c10060a01fdd 100644
--- a/pkgs/by-name/_3/_3proxy/package.nix
+++ b/pkgs/by-name/_3/_3proxy/package.nix
@@ -4,6 +4,9 @@
   fetchFromGitHub,
   pcre2,
   python3,
+  openssl,
+  cmake,
+  pkg-config,
   nixosTests,
 }:
 
@@ -18,7 +21,15 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-hLxafFU6nJ3I3NT3R24LPD7PBmQ1IZEbrVqvfmMZHIM=";
   };
 
-  buildInputs = [ pcre2 ];
+  buildInputs = [
+    pcre2
+    openssl
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
 
   nativeCheckInputs = [ python3 ];
 
@@ -26,32 +37,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   checkPhase = ''
     runHook preCheck
-    python3 tests/run.py -v
+    python3 ../tests/run.py -v
     runHook postCheck
   '';
 
-  # They use 'install -s', that calls the native strip instead of the cross.
-  # Don't strip binary on install, we strip it on fixup phase anyway.
   postPatch = ''
-    substituteInPlace Makefile.Linux \
-      --replace-fail "(INSTALL_BIN) -s" "(INSTALL_BIN)" \
-      --replace-fail "/usr" ""
-  '';
-
-  makeFlags = [
-    "-f Makefile.Linux"
-    "INSTALL=install"
-    "DESTDIR=${placeholder "out"}"
-    "CC:=$(CC)"
-  ];
-
-  postInstall = ''
-    rm -fr $out/var
+    substituteInPlace CMakeLists.txt \
+      --replace-fail " /Library" " Library" \
+      --replace-fail " /etc" " etc" \
+      --replace-fail " /opt" " opt" \
+      --replace-fail "/usr" "usr"
   '';
 
-  # common.c:208:9: error: initialization of 'int (*)(struct pollfd *, unsigned int,  int)' from incompatible pointer type 'int (*)(struct pollfd *, nfds_t,  int)' {aka 'int (*)(struct pollfd *, long unsigned int,  int)'}
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
-
   passthru.tests = {
     smoke-test = nixosTests._3proxy;
   };
@@ -60,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Tiny free proxy server";
     homepage = "https://github.com/3proxy/3proxy";
     license = lib.licenses.bsd2;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ misuzu ];
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "3proxy" finalAttrs.version;
   };
