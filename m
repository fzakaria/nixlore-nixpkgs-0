From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/33] docbook-xsl-*: leave no unpatched scripts executable
Date: Thu, 17 Sep 2026 10:09:04 +0000
Message-ID: <564161.patch.2c362364b52d@nixpkgs.nixlore.dev>
In-Reply-To: <564161@nixpkgs.nixlore.dev>
References: <564161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564161/commits/2c362364b52d63eb2f932522c8df637ae953a867
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../stylesheets/xslt/docbook-xsl/default.nix  | 22 ++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
index bb6f957c8b3b..360360d35910 100644
--- a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
+++ b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
@@ -5,9 +5,9 @@
   fetchurl,
   fetchpatch,
   findXMLCatalogs,
-  writeScriptBin,
+  writeShellScriptBin,
   ruby,
-  bash,
+  python3,
   withManOptDedupPatch ? false,
 }:
 
@@ -84,11 +84,23 @@ let
           runHook postInstall
         '';
 
-        passthru.dbtoepub = writeScriptBin "dbtoepub" ''
-          #!${bash}/bin/bash
-          exec -a dbtoepub ${ruby}/bin/ruby ${self}/share/xml/${finalAttrs.pname}/epub/bin/dbtoepub "$@"
+        preFixup = ''
+          # Don't pull in large dependencies for scripts, but also don't leave them impurely executable
+          # Requires ruby, included in passthru instead
+          chmod a-x $out/share/xml/${finalAttrs.pname}/epub/bin/dbtoepub
+          # Requires python, included in passthru instead
+          chmod a-x $out/share/xml/${finalAttrs.pname}/fo/pdf2index
         '';
 
+        passthru = {
+          dbtoepub = writeShellScriptBin "dbtoepub" ''
+            exec -a dbtoepub ${lib.getExe ruby} ${self}/share/xml/${finalAttrs.pname}/epub/bin/dbtoepub "$@"
+          '';
+          pdf2index = writeShellScriptBin "pdf2index" ''
+            exec -a pdf2index ${python3.interpreter} ${self}/share/xml/${finalAttrs.pname}/fo/pdf2index "$@"
+          '';
+        };
+
         __structuredAttrs = true;
 
         meta = {
