From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmscon: don't patch docbook xml manually
Date: Tue, 24 Mar 2026 18:08:36 +0000
Message-ID: <503113.patch.9f9d8eac4384@nixpkgs.nixlore.dev>
In-Reply-To: <503113@nixpkgs.nixlore.dev>
References: <503113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503113/commits/9f9d8eac43843971fa75cba342c28d2addd0e756
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kmscon/package.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
index afa8e2909951..36c7d867af7e 100644
--- a/pkgs/by-name/km/kmscon/package.nix
+++ b/pkgs/by-name/km/kmscon/package.nix
@@ -61,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     docbook_xsl
     pkg-config
     libxslt # xsltproc
+    docbook_xml_dtd_42
   ];
 
   outputs = [
@@ -72,14 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./sandbox.patch # Generate system units where they should be (nix store) instead of /etc/systemd/system
   ];
 
-  postPatch = ''
-    for i in ./docs/man/*.in; do
-      substituteInPlace "''${i}" \
-        --replace-fail "http://www.oasis-open.org/docbook/xml/4.2/docbookx.dtd" \
-                       "${docbook_xml_dtd_42}/xml/dtd/docbook/docbookx.dtd"
-    done
-  '';
-
   postFixup = ''
     substituteInPlace $out/bin/kmscon \
       --replace-fail "awk" "${lib.getExe gawk}"
