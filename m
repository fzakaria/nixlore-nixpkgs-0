From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] blahtexml: ensure xsltproc is available during build
Date: Mon, 25 May 2026 22:16:30 +0000
Message-ID: <524218.patch.14e686e1c33a@nixpkgs.nixlore.dev>
In-Reply-To: <524218@nixpkgs.nixlore.dev>
References: <524218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524218/commits/14e686e1c33a1c13fb99c45cab6a126c1ee07686
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0370b27ebb9750666b8386d4a202455fc0888b2f)
---
 pkgs/by-name/bl/blahtexml/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/blahtexml/package.nix b/pkgs/by-name/bl/blahtexml/package.nix
index 5d146930d141..909010fef9c9 100644
--- a/pkgs/by-name/bl/blahtexml/package.nix
+++ b/pkgs/by-name/bl/blahtexml/package.nix
@@ -3,6 +3,7 @@
   lib,
   stdenv,
   libiconv,
+  libxslt,
   texliveFull,
   xercesc,
 }:
@@ -35,7 +36,10 @@ stdenv.mkDerivation (finalAttrs: {
     "doc"
   ];
 
-  nativeBuildInputs = [ texliveFull ]; # scheme-full needed for ucs package
+  nativeBuildInputs = [
+    libxslt
+    texliveFull # scheme-full needed for ucs package
+  ];
   buildInputs = [ xercesc ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
   buildFlags = [
