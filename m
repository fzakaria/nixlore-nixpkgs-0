From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] docbook-xsl-*: add missing install hooks
Date: Fri, 18 Sep 2026 22:44:10 +0000
Message-ID: <564739.patch.8da82171f634@nixpkgs.nixlore.dev>
In-Reply-To: <564739@nixpkgs.nixlore.dev>
References: <564739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564739/commits/8da82171f634e42d34cf55c4cf76f3fc2803a496
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
index 3f00f85c4f0d..bb6f957c8b3b 100644
--- a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
+++ b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
@@ -67,6 +67,8 @@ let
         dontBuild = true;
 
         installPhase = ''
+          runHook preInstall
+
           dst=$out/share/xml/${finalAttrs.pname}
           mkdir -p $dst
           rm -rf RELEASE* README* INSTALL TODO NEWS* BUGS install.sh tools Makefile tests extensions webhelp
@@ -78,6 +80,8 @@ let
 
           # More backwards compatibility
           ln -s $dst $out/share/xml/docbook-xsl${legacySuffix}
+
+          runHook postInstall
         '';
 
         passthru.dbtoepub = writeScriptBin "dbtoepub" ''
