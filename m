From: "Kevin Brubeck Unhammer" <unhammer@fsfe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/76] lttoolbox: 3.7.6 -> 3.8.2
Date: Thu, 27 Aug 2026 19:20:04 +0000
Message-ID: <557137.patch.9aeef7005b59@nixpkgs.nixlore.dev>
In-Reply-To: <557137@nixpkgs.nixlore.dev>
References: <557137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557137/commits/9aeef7005b59660d1011289c837e862d38f938b5
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lt/lttoolbox/package.nix | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/lt/lttoolbox/package.nix b/pkgs/by-name/lt/lttoolbox/package.nix
index dd4e74203b78..1694d12e316a 100644
--- a/pkgs/by-name/lt/lttoolbox/package.nix
+++ b/pkgs/by-name/lt/lttoolbox/package.nix
@@ -2,10 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
-  autoreconfHook,
-  autoconf,
-  automake,
+  cmake,
   pkg-config,
   utf8cpp,
   libtool,
@@ -16,19 +13,17 @@
 
 stdenv.mkDerivation rec {
   pname = "lttoolbox";
-  version = "3.7.6";
+  version = "3.8.2";
 
   src = fetchFromGitHub {
     owner = "apertium";
     repo = "lttoolbox";
     tag = "v${version}";
-    hash = "sha256-T92TEhrWwPYW8e49rc0jfM0C3dmNYtuexhO/l5s+tQ0=";
+    hash = "sha256-g9mWHd9MzVKg/6zF7Fh7owFM3uX9vOQzX0IkrEzr5LY=";
   };
 
   nativeBuildInputs = [
-    autoreconfHook
-    autoconf
-    automake
+    cmake
     pkg-config
     utf8cpp
     libtool
@@ -40,12 +35,19 @@ stdenv.mkDerivation rec {
   buildFlags = [
     "CPPFLAGS=-I${utf8cpp}/include/utf8cpp"
   ];
+  cmakeFlags = [
+  ];
+
+  # Workaround based on
+  # https://github.com/NixOS/nixpkgs/issues/144170#issuecomment-1423195220
+  # for https://github.com/apertium/lttoolbox/issues/207
+  preInstall = ''
+    sed -i.tmp 's,[$$]{\(exec_\)*prefix}//nix/store,/nix/store,' ./lttoolbox.pc
+    rm ./lttoolbox.pc.tmp
+  '';
 
   nativeCheckInputs = [ python3 ];
   doCheck = true;
-  checkPhase = ''
-    python3 tests/run_tests.py
-  '';
 
   meta = {
     description = "Finite state compiler, processor and helper tools used by apertium";
