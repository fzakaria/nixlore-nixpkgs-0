From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vms-empire: 1.20 -> 1.23
Date: Thu, 19 Nov 2026 10:48:51 +0000
Message-ID: <590343.patch.7a6d2da31e16@nixpkgs.nixlore.dev>
In-Reply-To: <590343@nixpkgs.nixlore.dev>
References: <590343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590343/commits/7a6d2da31e16f145c343de425f1216b31547b40a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/vm/vms-empire/package.nix | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/vm/vms-empire/package.nix b/pkgs/by-name/vm/vms-empire/package.nix
index 1908f3c05214..1eff40d4021e 100644
--- a/pkgs/by-name/vm/vms-empire/package.nix
+++ b/pkgs/by-name/vm/vms-empire/package.nix
@@ -2,27 +2,23 @@
   lib,
   stdenv,
   fetchurl,
+  asciidoctor,
   ncurses,
-  xmlto,
-  docbook_xml_dtd_44,
-  docbook_xsl,
   installShellFiles,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vms-empire";
-  version = "1.20";
+  version = "1.23";
 
   src = fetchurl {
     url = "http://www.catb.org/~esr/vms-empire/vms-empire-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ILRmql+jlOhJ08yLBpnrpeI5fyMVzcXrXIll4n3lTbM=";
+    hash = "sha256-b8SSOnA2aXvRJ3hiWyL2tJYDMTWQRGgTZ2K0cLYtAOk=";
   };
 
   nativeBuildInputs = [
+    asciidoctor
     installShellFiles
-    xmlto
-    docbook_xml_dtd_44
-    docbook_xsl
   ];
 
   buildInputs = [
@@ -37,10 +33,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  postBuild = ''
-    xmlto man vms-empire.xml
-    xmlto html-nochunks vms-empire.xml
-  '';
+  buildFlags = [
+    "all"
+    "vms-empire.html"
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -48,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     install -D vms-empire.html -t ${placeholder "doc"}/share/doc/vms-empire/
     install -D vms-empire.desktop -t ${placeholder "out"}/share/applications/
     install -D vms-empire.png -t ${placeholder "out"}/share/icons/hicolor/48x48/apps/
-    install -D vms-empire.xml -t ${placeholder "out"}/share/appdata/
+    install -D vms-empire.adoc -t ${placeholder "out"}/share/appdata/
     installManPage empire.6
     runHook postInstall
   '';
