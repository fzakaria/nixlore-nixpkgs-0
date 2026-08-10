From: "state plumber" <273540141+state-plumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xmltoman: find required Perl libraries at runtime
Date: Mon, 10 Aug 2026 08:50:37 +0000
Message-ID: <551057.patch.866b0b28c043@nixpkgs.nixlore.dev>
In-Reply-To: <551057@nixpkgs.nixlore.dev>
References: <551057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551057/commits/866b0b28c0438b035de0e4ab1aa911cd0b93e093
X-GitHub-Login: state-plumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmltoman/package.nix | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/xm/xmltoman/package.nix b/pkgs/by-name/xm/xmltoman/package.nix
index 754d33cb61bd..3e7c9d87ef81 100644
--- a/pkgs/by-name/xm/xmltoman/package.nix
+++ b/pkgs/by-name/xm/xmltoman/package.nix
@@ -3,28 +3,31 @@
   stdenvNoCC,
   fetchFromGitHub,
   perlPackages,
-  perl,
   installShellFiles,
 }:
 
-stdenvNoCC.mkDerivation rec {
+let
+  inherit (perlPackages) perl;
+  perlInputs = with perlPackages; [
+    XMLParser
+    XMLTokeParser
+  ];
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "xmltoman";
   version = "0.6";
 
   src = fetchFromGitHub {
     owner = "atsb";
     repo = "xmltoman";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-EmFdGIeBEcTY0Pqp7BJded9WB/DaXWcMNWh6aTsZlLg=";
   };
 
-  nativeBuildInputs = [
-    perl
-    installShellFiles
-  ];
+  buildInputs = [ perl ] ++ perlInputs;
 
-  buildInputs = [
-    perlPackages.XMLTokeParser
+  nativeBuildInputs = finalAttrs.buildInputs ++ [
+    installShellFiles
   ];
 
   dontBuild = true;
@@ -36,6 +39,11 @@ stdenvNoCC.mkDerivation rec {
     mkdir -p $out
     perl xmltoman xml/xmltoman.1.xml > xmltoman.1
     perl xmltoman xml/xmlmantohtml.1.xml > xmlmantohtml.1
+
+    sed -e "2i ${
+      lib.concatMapStrings (i: "use lib '${i}/${perl.libPrefix}';") perlInputs
+    }" -i xmltoman xmlmantohtml
+
     install -d $out/bin $out/share/xmltoman
     install -m 0755 xmltoman xmlmantohtml $out/bin
     install -m 0644 xmltoman.dtd xmltoman.css xmltoman.xsl $out/share/xmltoman
@@ -52,4 +60,4 @@ stdenvNoCC.mkDerivation rec {
     mainProgram = "xmltoman";
     platforms = lib.platforms.all;
   };
-}
+})
