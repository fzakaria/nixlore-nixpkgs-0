From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] docbook-xml: enable strictDeps
Date: Wed, 12 Aug 2026 18:04:42 +0000
Message-ID: <551970.patch.29de1e70703e@nixpkgs.nixlore.dev>
In-Reply-To: <551970@nixpkgs.nixlore.dev>
References: <551970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551970/commits/29de1e70703ea3c92558a627a6d456fe6333b994
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix
index f809a357018e..f6ff27bc18c1 100644
--- a/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix
+++ b/pkgs/data/sgml+xml/schemas/xml-dtd/docbook/generic.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ unzip ];
   propagatedNativeBuildInputs = [ findXMLCatalogs ];
 
+  strictDeps = true;
+
   unpackPhase = ''
     mkdir -p $out/xml/dtd/docbook
     cd $out/xml/dtd/docbook
