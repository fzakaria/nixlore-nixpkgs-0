From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] blahtexml: build with texliveBasic instead of texliveFull
Date: Sat, 23 May 2026 21:04:02 +0000
Message-ID: <523465.patch.8a3fcf9c9e89@nixpkgs.nixlore.dev>
In-Reply-To: <523465@nixpkgs.nixlore.dev>
References: <523465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523465/commits/8a3fcf9c9e89ba9ea097436186253e5f2bfb30a3
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blahtexml/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blahtexml/package.nix b/pkgs/by-name/bl/blahtexml/package.nix
index 909010fef9c9..860fd4abbaa6 100644
--- a/pkgs/by-name/bl/blahtexml/package.nix
+++ b/pkgs/by-name/bl/blahtexml/package.nix
@@ -4,7 +4,7 @@
   stdenv,
   libiconv,
   libxslt,
-  texliveFull,
+  texliveBasic,
   xercesc,
 }:
 
@@ -38,7 +38,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     libxslt
-    texliveFull # scheme-full needed for ucs package
+    (texliveBasic.withPackages (ps: [
+      ps.cm-super
+      ps.ucs
+    ]))
   ];
   buildInputs = [ xercesc ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
