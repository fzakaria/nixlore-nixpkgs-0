From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_mescc-tools:_replace_`fetchFromSavannah`_with_mirro?= =?utf-8?q?r;_1.5.1_=E2=86=92_1.5.2?=
Date: Fri, 22 Aug 2025 23:17:52 +0000
Message-ID: <436013.patch.264b8fee01b2@nixpkgs.nixlore.dev>
In-Reply-To: <436013@nixpkgs.nixlore.dev>
References: <436013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436013/commits/264b8fee01b2d0ef1bddfae3edb190d5bde9cce5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mescc-tools/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/me/mescc-tools/package.nix b/pkgs/by-name/me/mescc-tools/package.nix
index 875e8e8bd5c0..2df8253addc8 100644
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
+  version = "1.5.2";
 
-  src = fetchFromSavannah {
-    repo = "mescc-tools";
-    rev = "Release_${finalAttrs.version}";
-    hash = "sha256-jFDrmzsjKEQKOKlsch1ceWtzUhoJAJVyHjXGVhjE9/U=";
+  src = fetchurl {
+    url = "mirror://savannah/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    hash = "sha256-k2wYbLNasuLRq03BG/DXJySNabKOv9sakgst1V8wU8k=";
   };
 
   # Don't use vendored M2libc
   postPatch = ''
-    rmdir M2libc
+    rm -r M2libc
     ln -s ${m2libc}/include/M2libc M2libc
+    patchShebangs --build Kaem/test.sh
   '';
 
   enableParallelBuilding = true;
