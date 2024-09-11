From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/33] qubes-core-vchan-xen: 4.1.4 -> 4.2.4
Date: Wed, 11 Sep 2024 15:55:28 +0000
Message-ID: <341215.patch.c781c8eeaab5@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215/commits/c781c8eeaab54e50c2c58a76d5de6cc4255f7248
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qubes/qubes-core-vchan-xen/default.nix    | 41 ++++++++++---------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix b/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix
index 7def14890300..54a6001c64ef 100644
--- a/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix
+++ b/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix
@@ -1,36 +1,39 @@
 { lib, stdenv
 , fetchFromGitHub
-, xen
+, qubes-vmm-xen
 }:
-
-stdenv.mkDerivation rec {
-  pname = "qubes-core-vchan-xen";
-  version = "4.1.4";
-
+let
+  version = "4.2.4";
   src = fetchFromGitHub {
     owner = "QubesOS";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256:02l1vs5c2jfw22gxvl2fb66m0d99n8ya1i7rphsb5cxsljvxary0";
+    repo = "qubes-core-vchan-xen";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-O7i5zK7S+d/O8oPMvm6szNR1Xq6qSBNE2+uFI/1mDEg=";
   };
+in
+stdenv.mkDerivation {
+  inherit version src;
+  pname = "qubes-core-vchan-xen";
+
+  buildInputs = [ qubes-vmm-xen.dev ];
 
-  buildInputs = [ xen ];
+  buildFlags = [ "all" ];
 
-  buildPhase = ''
-    make all PREFIX=/ LIBDIR="$out/lib" INCLUDEDIR="$out/include"
-  '';
+  makeFlags = [
+    "DESTDIR=/"
+    "PREFIX=/"
+    "LIBDIR=$(out)/lib"
+    "INCLUDEDIR=$(out)/include"
+  ];
 
-  installPhase = ''
-    make install DESTDIR=$out PREFIX=/
-  '';
+  # This flag needs to be enabled for Xen > 1.18.
+  env.CFLAGS = "-DHAVE_XC_DOMAIN_GETINFO_SINGLE";
 
   meta = with lib; {
     description = "Libraries required for the higher-level Qubes daemons and tools";
     homepage = "https://qubes-os.org";
     license = licenses.gpl2Plus;
-    maintainers = [ ];
+    maintainers = with maintainers; [ lach sigmasquadron ];
     platforms = platforms.linux;
-    broken = true;
   };
-
 }
