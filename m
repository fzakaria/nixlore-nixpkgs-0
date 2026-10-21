From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] deutex: build man page
Date: Wed, 21 Oct 2026 22:11:50 +0000
Message-ID: <577059.patch.fa9973391f70@nixpkgs.nixlore.dev>
In-Reply-To: <577059@nixpkgs.nixlore.dev>
References: <577059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577059/commits/fa9973391f70df9e85200e2392e5743128b66fd9
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deutex/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/de/deutex/package.nix b/pkgs/by-name/de/deutex/package.nix
index 7d4bd4be0ea5..71ef2e3633cd 100644
--- a/pkgs/by-name/de/deutex/package.nix
+++ b/pkgs/by-name/de/deutex/package.nix
@@ -2,8 +2,13 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  asciidoc,
   autoreconfHook,
+  docbook_xml_dtd_45,
+  docbook_xsl,
   libpng,
+  libxml2,
+  libxslt,
   nix-update-script,
   pkg-config,
   versionCheckHook,
@@ -24,6 +29,13 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    # a2x, for the man page
+    asciidoc
+    docbook_xml_dtd_45
+    docbook_xsl
+    libxml2
+    libxslt
+
     autoreconfHook
     pkg-config
   ];
@@ -32,6 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
   ];
 
+  configureFlags = [
+    (lib.enableFeature true "man")
+  ];
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
