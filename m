From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mergerfs: 2.40.2 -> 2.41.1
Date: Tue, 09 Dec 2025 03:45:52 +0000
Message-ID: <469169.patch.cda88a113efc@nixpkgs.nixlore.dev>
In-Reply-To: <469169@nixpkgs.nixlore.dev>
References: <469169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469169/commits/cda88a113efcbc043b8208d606c36e1f3ef02a5e
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/mergerfs/default.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/filesystems/mergerfs/default.nix b/pkgs/tools/filesystems/mergerfs/default.nix
index ff57c0c4ba78..fa15973aec95 100644
--- a/pkgs/tools/filesystems/mergerfs/default.nix
+++ b/pkgs/tools/filesystems/mergerfs/default.nix
@@ -15,15 +15,23 @@
 
 stdenv.mkDerivation rec {
   pname = "mergerfs";
-  version = "2.40.2";
+  version = "2.41.1";
 
   src = fetchFromGitHub {
     owner = "trapexit";
     repo = pname;
     rev = version;
-    sha256 = "sha256-3DfSGuTtM+h0IdtsIhLVXQxX5/Tj9G5Qcha3DWmyyq4=";
+    sha256 = "sha256-pXge+/5Ti4+e0aSbWLg6roIcg+3foAvSHP/Obd0EiE4=";
   };
 
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=unused-result"
+    "-Wno-error=maybe-uninitialized"
+
+    # NOTE: _FORTIFY_SOURCE requires compiling with optimization (-O)
+    "-O"
+  ];
+
   nativeBuildInputs = [
     automake
     autoconf
@@ -33,9 +41,7 @@ stdenv.mkDerivation rec {
     pandoc
     which
   ];
-  prePatch = ''
-    sed -i -e '/chown/d' -e '/chmod/d' libfuse/Makefile
-  '';
+
   buildInputs = [
     attr
     libiconv
@@ -50,6 +56,8 @@ stdenv.mkDerivation rec {
     "XATTR_AVAILABLE=1"
     "PREFIX=/"
     "SBINDIR=/bin"
+    "CHMOD=true"
+    "CHOWN=true"
   ];
   enableParallelBuilding = true;
 
