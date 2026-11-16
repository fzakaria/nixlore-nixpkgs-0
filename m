From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] systemd: add proper withMan flag
Date: Mon, 16 Nov 2026 08:23:56 +0000
Message-ID: <588926.patch.1169b09c1c43@nixpkgs.nixlore.dev>
In-Reply-To: <588926@nixpkgs.nixlore.dev>
References: <588926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588926/commits/1169b09c1c435bbdf6632615bb47f2402ba07362
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should only pass tools required for building the man page when we're
actually building it. Introduce a proper withMan flag instead of
implicitly deciding based on buildLibsOnly.
---
 pkgs/os-specific/linux/systemd/default.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 98166738a4cc..5bee52b2ef17 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -131,6 +131,7 @@
   withLocaled ? true,
   withLogind ? true,
   withMachined ? true,
+  withMan ? !buildLibsOnly,
   withNetworkd ? true,
   withNspawn ? !buildLibsOnly,
   withNss ? !stdenv.hostPlatform.isMusl,
@@ -276,7 +277,7 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
     "dev"
   ]
-  ++ (lib.optional (!buildLibsOnly) "man");
+  ++ (lib.optional withMan "man");
   separateDebugInfo = true;
   __structuredAttrs = true;
 
@@ -301,22 +302,24 @@ stdenv.mkDerivation (finalAttrs: {
     intltool
     gettext
 
-    libxslt
-    docbook_xsl
-    docbook_xml_dtd_42
-    docbook_xml_dtd_45
     bash
     (buildPackages.python3Packages.python.withPackages (
       ps:
       with ps;
       [
-        lxml
         jinja2
       ]
+      ++ lib.optional withMan ps.lxml
       ++ lib.optional withEfi ps.pyelftools
       ++ lib.optional (withUkify && finalAttrs.finalPackage.doCheck) ps.pefile
     ))
   ]
+  ++ lib.optionals withMan [
+    libxslt
+    docbook_xsl
+    docbook_xml_dtd_42
+    docbook_xml_dtd_45
+  ]
   ++ lib.optionals withLibBPF [
     bpftools
     buildPackages.llvmPackages.clang
@@ -527,7 +530,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "xenctrl" false)
     (lib.mesonEnable "gnutls" false)
     (lib.mesonEnable "xkbcommon" false)
-    (lib.mesonEnable "man" true)
+    (lib.mesonEnable "man" withMan)
     (lib.mesonEnable "nspawn" withNspawn)
 
     (lib.mesonBool "vconsole" withVConsole)
