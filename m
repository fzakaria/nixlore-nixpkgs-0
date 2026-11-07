From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] paxtest: 0.9.15 -> 0.10.0
Date: Sat, 07 Nov 2026 05:57:59 +0000
Message-ID: <584293.patch.969e13168d85@nixpkgs.nixlore.dev>
In-Reply-To: <584293@nixpkgs.nixlore.dev>
References: <584293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584293/commits/969e13168d85d198fb14c131c6e4ff01b4c5601b
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/opensrcsec/paxtest/blob/paxtest-0.10.0/ChangeLog
---
 pkgs/by-name/pa/paxtest/package.nix | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pa/paxtest/package.nix b/pkgs/by-name/pa/paxtest/package.nix
index 0f6c39f02553..59f22d78b047 100644
--- a/pkgs/by-name/pa/paxtest/package.nix
+++ b/pkgs/by-name/pa/paxtest/package.nix
@@ -1,27 +1,40 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  paxctl,
+  fetchFromGitHub,
+  which,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "paxtest";
-  version = "0.9.15";
+  version = "0.10.0";
 
-  src = fetchurl {
-    url = "https://www.grsecurity.net/~spender/paxtest-${finalAttrs.version}.tar.gz";
-    sha256 = "0zv6vlaszlik98gj9200sv0irvfzrvjn46rnr2v2m37x66288lym";
+  src = fetchFromGitHub {
+    owner = "opensrcsec";
+    repo = "paxtest";
+    tag = "paxtest-${finalAttrs.version}";
+    hash = "sha256-ynlLIcIJm22Padl5Rmw7bq62Vm3orrs/nr4iJE64jXc=";
   };
 
+  nativeBuildInputs = [ which ];
+
   enableParallelBuilding = true;
 
+  # https://github.com/opensrcsec/paxtest/pull/1
+  postPatch = ''
+    substituteInPlace src/Makefile.psm \
+      --replace-fail 'chmod 755 ../$@' 'chmod 755 $@'
+  '';
+
   makefile = "Makefile.psm";
+
   makeFlags = [
-    "PAXBIN=${paxctl}/bin/paxctl"
+    "-C"
+    "src"
     "BINDIR=$(out)/bin"
     "RUNDIR=$(out)/lib/paxtest"
   ];
+
   installFlags = [ "DESTDIR=\"\"" ];
 
   meta = {
