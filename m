From: "Armeen Mahdian" <armeen@fulminous-hill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mktemp: 1.7 -> unstable-2025-06-12
Date: Fri, 13 Feb 2026 09:48:48 +0000
Message-ID: <490059.patch.45fd8bc6cb2e@nixpkgs.nixlore.dev>
In-Reply-To: <490059@nixpkgs.nixlore.dev>
References: <490059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490059/commits/45fd8bc6cb2e8680b11b22c32d65aedd18ac196b
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mktemp/package.nix | 27 +++++++--------------------
 1 file changed, 7 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/mk/mktemp/package.nix b/pkgs/by-name/mk/mktemp/package.nix
index e0b6f1e88470..1ecc907fee64 100644
--- a/pkgs/by-name/mk/mktemp/package.nix
+++ b/pkgs/by-name/mk/mktemp/package.nix
@@ -1,35 +1,21 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  fetchpatch,
+  fetchgit,
   groff,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mktemp";
-  version = "1.7";
+  version = "unstable-2025-06-12";
 
   # Have `configure' avoid `/usr/bin/nroff' in non-chroot builds.
   NROFF = "${groff}/bin/nroff";
 
-  patches = [
-    # Pull upstream fix for parallel install failures.
-    (fetchpatch {
-      name = "parallel-install.patch";
-      url = "https://www.mktemp.org/repos/mktemp/raw-rev/eb87d96ce8b7";
-      hash = "sha256-cJ/0pFj8tOkByUwhlMwLNSQgTHyAU8svEkjKWWwsNmY=";
-    })
-  ];
-
-  # Don't use "install -s"
-  postPatch = ''
-    substituteInPlace Makefile.in --replace " 0555 -s " " 0555 "
-  '';
-
-  src = fetchurl {
-    url = "ftp://ftp.mktemp.org/pub/mktemp/mktemp-${finalAttrs.version}.tar.gz";
-    sha256 = "0x969152znxxjbj7387xb38waslr4yv6bnj5jmhb4rpqxphvk54f";
+  src = fetchgit {
+    url = "https://git.mktemp.org/mktemp.git";
+    rev = "315362892afbdfdde0b20780fee7e5aabe2c4ef8";
+    hash = "sha256-GeFCqU+YXeQHi4Nt0o/ooKlddDhRbgyk1hICL/cdHjw=";
   };
 
   enableParallelBuilding = true;
@@ -39,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "mktemp";
     homepage = "https://www.mktemp.org";
     license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ armeenm ];
     platforms = lib.platforms.unix;
   };
 })
