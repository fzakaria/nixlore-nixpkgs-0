From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] imapsync: add missing procps dependency
Date: Tue, 16 Dec 2025 06:47:27 +0000
Message-ID: <471264.patch.017b7574fcc0@nixpkgs.nixlore.dev>
In-Reply-To: <471264@nixpkgs.nixlore.dev>
References: <471264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471264/commits/017b7574fcc010b7ee7deccc5f1d6a5179639153
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imapsync/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/imapsync/package.nix b/pkgs/by-name/im/imapsync/package.nix
index 43ccee9bac56..fb90b09245f1 100644
--- a/pkgs/by-name/im/imapsync/package.nix
+++ b/pkgs/by-name/im/imapsync/package.nix
@@ -5,6 +5,7 @@
   perl,
   perlPackages,
   stdenv,
+  procps,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,7 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postInstall = ''
-    wrapProgram $out/bin/imapsync --set PERL5LIB $PERL5LIB
+    wrapProgram $out/bin/imapsync \
+      --set PERL5LIB $PERL5LIB \
+      --prefix PATH : ${lib.makeBinPath [ procps ]}
   '';
 
   nativeBuildInputs = [ makeWrapper ];
