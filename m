From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] docbook-xml: add missing phase hooks
Date: Mon, 24 Aug 2026 09:35:31 +0000
Message-ID: <556004.patch.5b7113a2da64@nixpkgs.nixlore.dev>
In-Reply-To: <556004@nixpkgs.nixlore.dev>
References: <556004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556004/commits/5b7113a2da644a772aa1534970bcdb948e6e0b25
X-GitHub-Login: aaronjheng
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
