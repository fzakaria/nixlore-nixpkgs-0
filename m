From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] diod: 1.0.24 -> 1.1.0
Date: Fri, 05 Sep 2025 01:58:15 +0000
Message-ID: <440298.patch.46114dbb0641@nixpkgs.nixlore.dev>
In-Reply-To: <440298@nixpkgs.nixlore.dev>
References: <440298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440298/commits/46114dbb06412713719156b9606ea158e75deba8
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/diod/default.nix | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/diod/default.nix b/pkgs/servers/diod/default.nix
index 778a806bf752..32c9af05dd7b 100644
--- a/pkgs/servers/diod/default.nix
+++ b/pkgs/servers/diod/default.nix
@@ -1,7 +1,9 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
   munge,
   lua,
   libcap,
@@ -11,18 +13,24 @@
 
 stdenv.mkDerivation rec {
   pname = "diod";
-  version = "1.0.24";
+  version = "1.1.0";
 
-  src = fetchurl {
-    url = "https://github.com/chaos/diod/releases/download/${version}/${pname}-${version}.tar.gz";
-    sha256 = "17wckwfsqj61yixz53nwkc35z66arb1x3napahpi64m7q68jn7gl";
+  src = fetchFromGitHub {
+    owner = "chaos";
+    repo = "diod";
+    tag = "v${version}";
+    hash = "sha256-Fz+qvgw5ipyAcZlWBGkmSHuGrZ95i5OorLN3dkdsYKU=";
   };
 
   postPatch = ''
-    substituteInPlace diod/xattr.c --replace attr/xattr.h sys/xattr.h
-    sed -i -e '/sys\/types\.h>/a #include <sys/sysmacros.h>' diod/ops.c
+    sed -i configure.ac -e '/git describe/c ${version})'
   '';
 
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
   buildInputs = [
     munge
     lua
@@ -31,6 +39,11 @@ stdenv.mkDerivation rec {
     ncurses
   ];
 
+  configureFlags = [
+    "--with-systemdsystemunitdir=$(out)/lib/systemd/system/"
+    "--sysconfdir=/etc"
+  ];
+
   meta = {
     description = "I/O forwarding server that implements a variant of the 9P protocol";
     maintainers = with lib.maintainers; [ rnhmjoj ];
