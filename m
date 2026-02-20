From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ilbc: modernize
Date: Fri, 20 Feb 2026 10:36:13 +0000
Message-ID: <492428.patch.fba809c4babc@nixpkgs.nixlore.dev>
In-Reply-To: <492428@nixpkgs.nixlore.dev>
References: <492428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492428/commits/fba809c4babc56c65a7c138e55bd8a938210e372
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/il/ilbc/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/il/ilbc/package.nix b/pkgs/by-name/il/ilbc/package.nix
index b8e34d5d8f3d..73dfdf329eb0 100644
--- a/pkgs/by-name/il/ilbc/package.nix
+++ b/pkgs/by-name/il/ilbc/package.nix
@@ -7,11 +7,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "ilbc-rfc3951";
+  pname = "ilbc-rfc3951";
+  version = "0-unstable-2004-12-03";
 
   script = ./extract-cfile.awk;
 
-  rfc3951 = fetchurl {
+  src = fetchurl {
     url = "http://www.ietf.org/rfc/rfc3951.txt";
     sha256 = "0zf4mvi3jzx6zjrfl2rbhl2m68pzbzpf1vbdmn7dqbfpcb67jpdy";
   };
@@ -19,9 +20,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
 
   unpackPhase = ''
-    mkdir -v ${name}
-    cd ${name}
-    ${gawk}/bin/gawk -f ${script} ${rfc3951}
+    mkdir -v ${pname}
+    cd ${pname}
+    ${lib.getExe gawk} -f ${script} $src
     cp -v ${./CMakeLists.txt} CMakeLists.txt
   '';
 
@@ -32,5 +33,6 @@ stdenv.mkDerivation rec {
 
   meta = {
     platforms = lib.platforms.unix;
+    license = lib.licenses.free;
   };
 }
