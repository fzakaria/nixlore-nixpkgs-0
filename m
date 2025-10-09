From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ettercap: 0.8.3.1 -> 0.8.4-unstable-2025-07-16
Date: Thu, 09 Oct 2025 10:20:33 +0000
Message-ID: <450238.patch.689802620f08@nixpkgs.nixlore.dev>
In-Reply-To: <450238@nixpkgs.nixlore.dev>
References: <450238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450238/commits/689802620f086fa789e5688bc535aad050971185
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ettercap/package.nix | 70 +++++++++++++---------------
 1 file changed, 33 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/et/ettercap/package.nix b/pkgs/by-name/et/ettercap/package.nix
index 2594ee53644a..518673ddc945 100644
--- a/pkgs/by-name/et/ettercap/package.nix
+++ b/pkgs/by-name/et/ettercap/package.nix
@@ -1,72 +1,68 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  fetchpatch2,
+  atk,
+  bison,
   cmake,
-  libpcap,
-  libnet,
-  zlib,
   curl,
-  pcre2,
-  openssl,
-  ncurses,
-  glib,
-  gtk3,
-  atk,
-  pango,
+  fetchFromGitHub,
   flex,
-  bison,
   geoip,
+  glib,
+  gtk3,
   harfbuzz,
+  libmaxminddb,
+  libnet,
+  libpcap,
+  ncurses,
+  openssl,
+  pango,
+  pcre2,
   pkg-config,
+  zlib,
 }:
 
 stdenv.mkDerivation rec {
   pname = "ettercap";
-  version = "0.8.3.1";
+  version = "0.8.4-unstable-2025-07-16";
 
   src = fetchFromGitHub {
     owner = "Ettercap";
     repo = "ettercap";
-    tag = "v${version}";
-    hash = "sha256-LDzsr1iEpy46b2VDZbYPTRIq15eiFlbBNCsGpLQOruk=";
+    rev = "26ef2d2e1432b866460f9c4ddf9e4dce3db1a5ab";
+    hash = "sha256-T3LsOD2LGbk4f5un3l5Ybf5/kgYQJfw7lGa2UXB/brY=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "curl-8.patch";
-      url = "https://github.com/Ettercap/ettercap/commit/9ec4066addc49483e40055e0738c2e0ef144702f.diff";
-      sha256 = "6D8lIxub0OS52BFr42yWRyqS2Q5CrpTLTt6rcItXFMM=";
-    })
-  ];
-
   strictDeps = true;
+
   nativeBuildInputs = [
+    bison
     cmake
     flex
-    bison
     pkg-config
   ];
+
   buildInputs = [
-    libpcap
-    libnet
-    zlib
+    atk
     curl
-    pcre2
-    openssl
-    ncurses
+    geoip
     glib
     gtk3
-    atk
-    pango
-    geoip
     harfbuzz
+    libmaxminddb
+    libnet
+    libpcap
+    ncurses
+    openssl
+    pango
+    pcre2
+    zlib
   ];
 
   preConfigure = ''
-    substituteInPlace CMakeLists.txt --replace /etc \$\{INSTALL_PREFIX\}/etc \
-                                     --replace /usr \$\{INSTALL_PREFIX\}
+    substituteInPlace CMakeLists.txt \
+      --replace-fail /etc \$\{INSTALL_PREFIX\}/etc \
+      --replace-fail /usr \$\{INSTALL_PREFIX\}
   '';
 
   cmakeFlags = [
@@ -87,7 +83,7 @@ stdenv.mkDerivation rec {
       analysis.
     '';
     homepage = "https://www.ettercap-project.org/";
-    changelog = "https://github.com/Ettercap/ettercap/releases/tag/${src.tag}";
+    changelog = "https://github.com/Ettercap/ettercap/releases/tag/${version}";
     license = licenses.gpl2Plus;
     platforms = platforms.unix;
     maintainers = with maintainers; [ pSub ];
