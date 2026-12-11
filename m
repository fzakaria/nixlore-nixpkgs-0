From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] autorevision: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:23:44 +0000
Message-ID: <600699.patch.51ffa7632958@nixpkgs.nixlore.dev>
In-Reply-To: <600699@nixpkgs.nixlore.dev>
References: <600699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600699/commits/51ffa76329582e82e1fbba04dab534985361b50e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autorevision/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/autorevision/package.nix b/pkgs/by-name/au/autorevision/package.nix
index 1eaa4ac2be2a..3920225f2187 100644
--- a/pkgs/by-name/au/autorevision/package.nix
+++ b/pkgs/by-name/au/autorevision/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   fetchurl,
   asciidoc,
   libxml2,
@@ -22,7 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-3ktLVC73m2xddq5BhxVKw/FJd6pZ5RVb7fv29dxUoRE=";
   };
 
-  buildInputs = [
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
     asciidoc
     libxml2
     docbook_xml_dtd_45
@@ -30,6 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
     docbook_xsl
   ];
 
+  # Shebang of autorevision
+  buildInputs = lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive;
+
   installFlags = [ "prefix=$(out)" ];
 
   postInstall = ''
