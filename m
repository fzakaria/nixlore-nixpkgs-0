From: "void01n" <aetherlowk@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] simplepkg: install a real bin/pkg wrapper for bash/zsh support
Date: Sat, 22 Aug 2026 00:09:08 +0000
Message-ID: <555243.patch.010223a87494@nixpkgs.nixlore.dev>
In-Reply-To: <555243@nixpkgs.nixlore.dev>
References: <555243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555243/commits/010223a874941a512e3b344ad7cd274a16811c4f
X-GitHub-Login: axiomwtf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplepkg/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/si/simplepkg/package.nix b/pkgs/by-name/si/simplepkg/package.nix
index 05593d4f3d4a..905af001549f 100644
--- a/pkgs/by-name/si/simplepkg/package.nix
+++ b/pkgs/by-name/si/simplepkg/package.nix
@@ -5,38 +5,42 @@
   nix,
   git,
   sqlite,
+  fish,
+  makeWrapper,
 }:
-
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "simplepkg";
   version = "0.1.0";
-
   src = fetchFromGitHub {
     owner = "void01n";
     repo = "simple-pkg";
     tag = "v${finalAttrs.version}";
     hash = "sha256-eYQ7szXFhI8azEz86OL3OjkLbdHtZgADRuZ1A+Gu6/E=";
   };
-
   dontBuild = true;
   dontConfigure = true;
-
+  nativeBuildInputs = [ makeWrapper ];
   installPhase = ''
     runHook preInstall
-
     mkdir -p $out/share/fish/vendor_functions.d
     cp pkg.fish $out/share/fish/vendor_functions.d/
     cp pkg-import.fish $out/share/fish/vendor_functions.d/
 
+    mkdir -p $out/bin
+    cat > $out/bin/pkg <<'EOF'
+#!/usr/bin/env bash
+exec fish -c 'pkg $argv' -- "$@"
+EOF
+    chmod +x $out/bin/pkg
+    wrapProgram $out/bin/pkg --prefix PATH : ${lib.makeBinPath [ fish ]}
+
     runHook postInstall
   '';
-
   propagatedBuildInputs = [
     nix
     git
     sqlite
   ];
-
   meta = {
     description = "Declarative-feeling pkg manager for NixOS packages.nix";
     homepage = "https://github.com/void01n/simple-pkg";
