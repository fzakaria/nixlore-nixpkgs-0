From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pango: enable structuredAttrs, use --replace-fail
Date: Fri, 20 Nov 2026 13:41:11 +0000
Message-ID: <590864.patch.0dd591fa46c8@nixpkgs.nixlore.dev>
In-Reply-To: <590864@nixpkgs.nixlore.dev>
References: <590864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590864/commits/0dd591fa46c864acfe4f81f9bc26a7c31707ed33
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pango/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/pango/package.nix b/pkgs/by-name/pa/pango/package.nix
index 8248ff8a8367..95ea16d3e6ec 100644
--- a/pkgs/by-name/pa/pango/package.nix
+++ b/pkgs/by-name/pa/pango/package.nix
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
   # TODO: send upstream
   postPatch = ''
     substituteInPlace docs/meson.build \
-      --replace "'gi-docgen', req" "'gi-docgen', native:true, req"
+      --replace-fail "'gi-docgen', req" "'gi-docgen', native:true, req"
   '';
 
   doCheck = false; # test-font: FAIL
@@ -117,6 +117,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library for laying out and rendering of text, with an emphasis on internationalization";
 
