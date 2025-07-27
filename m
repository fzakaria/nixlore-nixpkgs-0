From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_mescc-tools:_1.5.1_=E2=86=92_1.7.0?=
Date: Sun, 27 Jul 2025 01:05:10 +0000
Message-ID: <428739.patch.5a8ddbbfd1a7@nixpkgs.nixlore.dev>
In-Reply-To: <428739@nixpkgs.nixlore.dev>
References: <428739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428739/commits/5a8ddbbfd1a753336a746501e72e66f179c6b76f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mescc-tools/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/me/mescc-tools/package.nix b/pkgs/by-name/me/mescc-tools/package.nix
index 875e8e8bd5c0..7b3426aecacf 100644
--- a/pkgs/by-name/me/mescc-tools/package.nix
+++ b/pkgs/by-name/me/mescc-tools/package.nix
@@ -1,25 +1,25 @@
 {
   lib,
   stdenv,
-  fetchFromSavannah,
+  fetchurl,
   m2libc,
   which,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mescc-tools";
-  version = "1.5.1";
+  version = "1.7.0";
 
-  src = fetchFromSavannah {
-    repo = "mescc-tools";
-    rev = "Release_${finalAttrs.version}";
-    hash = "sha256-jFDrmzsjKEQKOKlsch1ceWtzUhoJAJVyHjXGVhjE9/U=";
+  src = fetchurl {
+    url = "mirror://savannah/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    hash = "sha256-toL3v1dvieVdCxxjjZ3i2b6yhVciaPWPq/TtFNm2V1w=";
   };
 
   # Don't use vendored M2libc
   postPatch = ''
-    rmdir M2libc
+    rm -r M2libc
     ln -s ${m2libc}/include/M2libc M2libc
+    patchShebangs --build Kaem/test.sh
   '';
 
   enableParallelBuilding = true;
