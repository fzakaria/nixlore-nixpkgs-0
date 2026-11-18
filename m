From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] docbook_sgml_dtd_41: enable strictDeps, enable structuredAttrs
Date: Wed, 18 Nov 2026 15:03:41 +0000
Message-ID: <589949.patch.e67e74e0b1fe@nixpkgs.nixlore.dev>
In-Reply-To: <589949@nixpkgs.nixlore.dev>
References: <589949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589949/commits/e67e74e0b1fe981634c7e29d14028850732b026e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docbook_sgml_dtd_41/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/do/docbook_sgml_dtd_41/package.nix b/pkgs/by-name/do/docbook_sgml_dtd_41/package.nix
index b417674798b2..d6e4233fe47d 100644
--- a/pkgs/by-name/do/docbook_sgml_dtd_41/package.nix
+++ b/pkgs/by-name/do/docbook_sgml_dtd_41/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ unzip ];
 
+  strictDeps = true;
+
   installPhase = ''
     o=$out/sgml/dtd/docbook-4.1
     mkdir -p $o
@@ -36,6 +38,8 @@ stdenv.mkDerivation {
     sed -e "s/iso-/ISO/" -e "s/.gml//" -i docbook.cat
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     platforms = lib.platforms.unix;
   };
