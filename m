From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] polyml: Fix polyc linking script
Date: Thu, 04 Jun 2026 14:42:05 +0000
Message-ID: <527992.patch.415d0f4cdca4@nixpkgs.nixlore.dev>
In-Reply-To: <527992@nixpkgs.nixlore.dev>
References: <527992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527992/commits/415d0f4cdca49b2ddbe69ccf7e567965053d7894
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

polyc linking script hardcodes the linker to be the value of `$CXX` at
compile time. This is bad for environments without `g++` in path. Fix
this by patching the correct path into the script.

Co-Authored-By: Ricardo Correia <someplaceguy@wizy.org>
Co-Authored-By: Ivan Trubach <mr.trubach@icloud.com>
(cherry picked from commit 3a717e7522076b62cc6a9f49551cd82acb79e8bc)
---
 pkgs/by-name/po/polyml/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/po/polyml/package.nix b/pkgs/by-name/po/polyml/package.nix
index d8f6aff45d7f..18674635298b 100644
--- a/pkgs/by-name/po/polyml/package.nix
+++ b/pkgs/by-name/po/polyml/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  pkgsHostTarget,
   fetchFromGitHub,
   autoreconfHook,
   gmp,
@@ -35,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libffi
     gmp
+    pkgsHostTarget.stdenv.cc
   ];
 
   nativeBuildInputs = [ autoreconfHook ];
@@ -45,6 +47,11 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-gmp"
   ];
 
+  preInstall = ''
+    substituteInPlace polyc \
+      --replace-fail "LINK=\"$CXX\"" "LINK=\"${lib.getExe' pkgsHostTarget.stdenv.cc "c++"}\""
+  '';
+
   doCheck = true;
 
   meta = {
