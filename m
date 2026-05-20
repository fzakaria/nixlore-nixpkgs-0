From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tsduck: use regular asciidoctor
Date: Wed, 20 May 2026 21:59:22 +0000
Message-ID: <522397.patch.0ebabbb6a428@nixpkgs.nixlore.dev>
In-Reply-To: <522397@nixpkgs.nixlore.dev>
References: <522397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522397/commits/0ebabbb6a42825097a0caba36a5c47a8b0ddd802
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From some reason, asciidoctor-with-extensions, when that includes
`prawn-gmagick` (see #522397), causes a build failure.
---
 pkgs/by-name/ts/tsduck/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ts/tsduck/package.nix b/pkgs/by-name/ts/tsduck/package.nix
index f43dfb2d021d..9a854e454e90 100644
--- a/pkgs/by-name/ts/tsduck/package.nix
+++ b/pkgs/by-name/ts/tsduck/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   # build and doc tooling
-  asciidoctor-with-extensions,
+  asciidoctor,
   doxygen,
   graphviz,
   python3,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    asciidoctor-with-extensions
+    asciidoctor
     doxygen
     graphviz
     python3
