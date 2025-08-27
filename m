From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virt-top: fix build with gettext 0.25
Date: Wed, 27 Aug 2025 09:36:35 +0000
Message-ID: <437463.patch.a86f5c0580a3@nixpkgs.nixlore.dev>
In-Reply-To: <437463@nixpkgs.nixlore.dev>
References: <437463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437463/commits/a86f5c0580a314a33a9fb2897d1b2a1cf41f5876
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/virt-top/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/virt-top/default.nix b/pkgs/applications/virtualization/virt-top/default.nix
index 04844d214c67..57fe22216e59 100644
--- a/pkgs/applications/virtualization/virt-top/default.nix
+++ b/pkgs/applications/virtualization/virt-top/default.nix
@@ -7,6 +7,7 @@
   libxml2,
   pkg-config,
   getopt,
+  gettext,
 }:
 
 stdenv.mkDerivation rec {
@@ -43,9 +44,10 @@ stdenv.mkDerivation rec {
     ]
     ++ [ libxml2 ];
 
-  prePatch = ''
+  postPatch = ''
     substituteInPlace ocaml-dep.sh.in --replace-fail '#!/bin/bash' '#!${stdenv.shell}'
     substituteInPlace ocaml-link.sh.in --replace-fail '#!/bin/bash' '#!${stdenv.shell}'
+    substituteInPlace configure.ac --replace-fail 'AC_CONFIG_MACRO_DIR([m4])' 'AC_CONFIG_MACRO_DIRS([m4 ${gettext}/share/gettext/m4])'
   '';
 
   meta = {
