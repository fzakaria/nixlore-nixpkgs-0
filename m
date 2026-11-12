From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docbook5: enable strictDeps, enable structuredAttrs, use --replace-fail
Date: Thu, 12 Nov 2026 19:13:01 +0000
Message-ID: <587317.patch.62036e4d53d0@nixpkgs.nixlore.dev>
In-Reply-To: <587317@nixpkgs.nixlore.dev>
References: <587317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587317/commits/62036e4d53d01f516a8453ff757f40e074794784
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docbook5/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/docbook5/package.nix b/pkgs/by-name/do/docbook5/package.nix
index 173d9daacd14..2337e6413657 100644
--- a/pkgs/by-name/do/docbook5/package.nix
+++ b/pkgs/by-name/do/docbook5/package.nix
@@ -16,12 +16,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ unzip ];
 
+  strictDeps = true;
+
   installPhase = ''
     dst=$out/share/xml/docbook-5.0
     mkdir -p $dst
     cp -prv * $dst/
 
-    substituteInPlace $dst/catalog.xml --replace 'uri="' "uri=\"$dst/"
+    substituteInPlace $dst/catalog.xml --replace-fail 'uri="' "uri=\"$dst/"
 
     rm -rf $dst/docs $dst/ChangeLog
 
@@ -31,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $dst/dtd $out/xml/dtd/docbook
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Schemas for DocBook 5.0, a semantic markup language for technical documentation";
     homepage = "https://docbook.org/xml/5.0/";
