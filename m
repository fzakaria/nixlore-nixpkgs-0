From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] blahtexml: build with texliveBasic instead of texliveFull
Date: Mon, 25 May 2026 22:16:31 +0000
Message-ID: <524218.patch.093a53d7ad21@nixpkgs.nixlore.dev>
In-Reply-To: <524218@nixpkgs.nixlore.dev>
References: <524218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524218/commits/093a53d7ad21ac2ad7a0ced92eb347f008ec1645
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a3fcf9c9e89ba9ea097436186253e5f2bfb30a3)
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
 
