From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] docbook-xml: add missing phase hooks
Date: Wed, 12 Aug 2026 18:04:44 +0000
Message-ID: <551970.patch.555cbe936805@nixpkgs.nixlore.dev>
In-Reply-To: <551970@nixpkgs.nixlore.dev>
References: <551970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551970/commits/555cbe936805dfdb45d97f45ef619ef324f741d6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix
index 15c33f4b6056..4932495a8d76 100644
--- a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix
+++ b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix
@@ -23,12 +23,15 @@ stdenv.mkDerivation {
   strictDeps = true;
 
   unpackPhase = ''
+    runHook preUnpack
     mkdir -p $out/xml/dtd/docbook
     cd $out/xml/dtd/docbook
     unpackFile $src
+    runHook postUnpack
   '';
 
   installPhase = ''
+    runHook preInstall
     find . -type f -exec chmod -x {} \;
     runHook postInstall
   '';
