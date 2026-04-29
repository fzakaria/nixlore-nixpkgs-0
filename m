From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfitsio: 4.6.3 -> 4.6.4
Date: Wed, 29 Apr 2026 19:11:11 +0000
Message-ID: <514819.patch.74b4c647a3c7@nixpkgs.nixlore.dev>
In-Reply-To: <514819@nixpkgs.nixlore.dev>
References: <514819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514819/commits/74b4c647a3c77f584bba747fac809222d53c7bd1
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Removes upstreamed patch `cfitsio-pc-cmake.patch`
- Removes `doc` output as PDFs are no longer in release archive
---
 pkgs/by-name/cf/cfitsio/cfitsio-pc-cmake.patch | 14 --------------
 pkgs/by-name/cf/cfitsio/package.nix            | 10 ++--------
 2 files changed, 2 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/cf/cfitsio/cfitsio-pc-cmake.patch

diff --git a/pkgs/by-name/cf/cfitsio/cfitsio-pc-cmake.patch b/pkgs/by-name/cf/cfitsio/cfitsio-pc-cmake.patch
deleted file mode 100644
index 4a3bdb81f246..000000000000
--- a/pkgs/by-name/cf/cfitsio/cfitsio-pc-cmake.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/cfitsio.pc.cmake b/cfitsio.pc.cmake
-index 949b80e..6ffcaa6 100644
---- a/cfitsio.pc.cmake
-+++ b/cfitsio.pc.cmake
-@@ -1,7 +1,7 @@
- prefix=@CMAKE_INSTALL_PREFIX@
- exec_prefix=${prefix}
--libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
--includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
-+libdir="@CMAKE_INSTALL_FULL_LIBDIR@"
-+includedir="@CMAKE_INSTALL_FULL_INCLUDEDIR@"
- 
- Name: cfitsio
- Description: FITS File Subroutine Library
diff --git a/pkgs/by-name/cf/cfitsio/package.nix b/pkgs/by-name/cf/cfitsio/package.nix
index e26469e27af1..fea31a4e330d 100644
--- a/pkgs/by-name/cf/cfitsio/package.nix
+++ b/pkgs/by-name/cf/cfitsio/package.nix
@@ -11,24 +11,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cfitsio";
-  version = "4.6.3";
+  version = "4.6.4";
 
   src = fetchFromGitHub {
     owner = "HEASARC";
     repo = "cfitsio";
     tag = "cfitsio-${finalAttrs.version}";
-    hash = "sha256-nKxX3YNRJZpmcP8/0O2pMsYjcH6vzAWMpqaHYO+HoUo=";
+    hash = "sha256-8AFPTr8j8f+x1h78IXOV8GHkDPWvI8w8aRxyke3Dras=";
   };
 
   outputs = [
     "bin"
     "dev"
     "out"
-    "doc"
-  ];
-
-  patches = [
-    ./cfitsio-pc-cmake.patch
   ];
 
   nativeBuildInputs = [
@@ -68,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
   # Fixup installation
   # Remove installed test tools and benchmark
   postInstall = ''
-    install -Dm644 -t "$out/share/doc/${finalAttrs.pname}" ../docs/*.pdf
     rm "$out/bin/cookbook"
     rmdir "$out/bin"
     rm "$bin/bin/smem" "$bin/bin/speed"
