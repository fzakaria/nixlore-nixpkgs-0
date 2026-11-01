From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsbml: 5.20.4 -> 5.21.2
Date: Sun, 01 Nov 2026 22:52:14 +0000
Message-ID: <581987.patch.9805b14da68b@nixpkgs.nixlore.dev>
In-Reply-To: <581987@nixpkgs.nixlore.dev>
References: <581987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581987/commits/9805b14da68b8009bc57c8c235ab48eb6626f9f9
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsbml/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libsbml/package.nix b/pkgs/by-name/li/libsbml/package.nix
index d7209c4d136e..ebd426d879d3 100644
--- a/pkgs/by-name/li/libsbml/package.nix
+++ b/pkgs/by-name/li/libsbml/package.nix
@@ -6,19 +6,21 @@
   pkg-config,
   bzip2,
   libxml2,
+  nix-update-script,
   swig,
+  zlib,
   python ? null,
   withPython ? false,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsbml";
-  version = "5.20.4";
+  version = "5.21.2";
 
   src = fetchFromGitHub {
     owner = "sbmlteam";
     repo = "libsbml";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-qWTN033YU4iWzt+mXQaP5W/6IF5nebF4PwNVkyL8wTg=";
+    hash = "sha256-zQzVTC2bWV7cgimu6sRq7IA4Kix8ubxVfVQJUo8Ft2Q=";
   };
 
   nativeBuildInputs = [
@@ -29,8 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withPython python.pkgs.pythonImportsCheckHook;
 
   buildInputs = [
-    bzip2.dev
+    bzip2
     libxml2
+    zlib
   ]
   ++ lib.optional withPython python;
 
@@ -49,6 +52,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   pythonImportsCheck = [ "libsbml" ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Library for manipulating Systems Biology Markup Language (SBML)";
     homepage = "https://github.com/sbmlteam/libsbml";
