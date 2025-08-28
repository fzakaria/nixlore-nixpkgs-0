From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcalib: 0.10 -> 0.11
Date: Thu, 28 Aug 2025 12:53:30 +0000
Message-ID: <437905.patch.9dd098a63064@nixpkgs.nixlore.dev>
In-Reply-To: <437905@nixpkgs.nixlore.dev>
References: <437905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437905/commits/9dd098a6306486ea75beaa5e351592b6613eb7b9
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/OpenICC/xcalib/compare/0.10...0.11
---
 pkgs/by-name/xc/xcalib/package.nix | 39 ++++++++++++++++--------------
 1 file changed, 21 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/xc/xcalib/package.nix b/pkgs/by-name/xc/xcalib/package.nix
index a1c789fef49a..515fb2b9cc8a 100644
--- a/pkgs/by-name/xc/xcalib/package.nix
+++ b/pkgs/by-name/xc/xcalib/package.nix
@@ -1,42 +1,45 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromGitea,
+  cmake,
+  ninja,
   libX11,
   libXxf86vm,
-  libXext,
   libXrandr,
+  samurai,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xcalib";
-  version = "0.10";
+  version = "0.11";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitea {
+    domain = "codeberg.org";
     owner = "OpenICC";
     repo = "xcalib";
-    rev = version;
-    sha256 = "05fzdjmhiafgi2jf0k41i3nm0837a78sb6yv59cwc23nla8g0bhr";
+    tag = finalAttrs.version;
+    hash = "sha256-o0pizV4Qrb9wfVKVNH2Ifb9tr7N7iveVHQB39WVCl8w=";
   };
 
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
   buildInputs = [
     libX11
     libXxf86vm
-    libXext
     libXrandr
+    samurai
   ];
 
-  installPhase = ''
-    mkdir -p $out/bin
-    cp xcalib $out/bin/
-  '';
-
-  meta = with lib; {
-    inherit (src.meta) homepage;
+  meta = {
+    inherit (finalAttrs.src.meta) homepage;
     description = "Tiny monitor calibration loader for X and MS-Windows";
-    license = licenses.gpl2Plus;
+    license = lib.licenses.gpl2Plus;
     maintainers = [ ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
     mainProgram = "xcalib";
   };
-}
+})
