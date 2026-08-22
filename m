From: "void01n" <aetherlowk@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] simplepkg: use writeShellScriptBin for wrapper to avoid heredoc/treefmt conflict
Date: Sat, 22 Aug 2026 00:09:11 +0000
Message-ID: <555243.patch.0148f54c7847@nixpkgs.nixlore.dev>
In-Reply-To: <555243@nixpkgs.nixlore.dev>
References: <555243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555243/commits/0148f54c78475ecb9c45e8b77972f648f2179c40
X-GitHub-Login: axiomwtf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplepkg/package.nix | 29 +++++++++++++++------------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/si/simplepkg/package.nix b/pkgs/by-name/si/simplepkg/package.nix
index d44d22ffd49e..b5b0e7bdd573 100644
--- a/pkgs/by-name/si/simplepkg/package.nix
+++ b/pkgs/by-name/si/simplepkg/package.nix
@@ -7,7 +7,13 @@
   sqlite,
   fish,
   makeWrapper,
+  writeShellScriptBin,
 }:
+let
+  pkgWrapper = writeShellScriptBin "pkg" ''
+    exec fish -c 'pkg $argv' -- "$@"
+  '';
+in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "simplepkg";
   version = "0.1.0";
@@ -23,20 +29,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   dontConfigure = true;
   nativeBuildInputs = [ makeWrapper ];
   installPhase = ''
-        runHook preInstall
-        mkdir -p $out/share/fish/vendor_functions.d
-        cp pkg.fish $out/share/fish/vendor_functions.d/
-        cp pkg-import.fish $out/share/fish/vendor_functions.d/
+    runHook preInstall
+    mkdir -p $out/share/fish/vendor_functions.d
+    cp pkg.fish $out/share/fish/vendor_functions.d/
+    cp pkg-import.fish $out/share/fish/vendor_functions.d/
 
-        mkdir -p $out/bin
-        cat > $out/bin/pkg <<'INNEREOF'
-    #!/usr/bin/env bash
-    exec fish -c 'pkg $argv' -- "$@"
-    INNEREOF
-        chmod +x $out/bin/pkg
-        wrapProgram $out/bin/pkg --prefix PATH : ${lib.makeBinPath [ fish ]}
+    mkdir -p $out/bin
+    cp ${pkgWrapper}/bin/pkg $out/bin/pkg
+    chmod +x $out/bin/pkg
+    wrapProgram $out/bin/pkg --prefix PATH : ${lib.makeBinPath [ fish ]}
 
-        runHook postInstall
+    runHook postInstall
   '';
   propagatedBuildInputs = [
     nix
@@ -45,7 +48,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   ];
   meta = {
     description = "Declarative-feeling pkg manager for NixOS packages.nix";
-    homepage = "https://github.com/void01n/simple-pkg";
+    homepage = "https://github.com/void01n/simple-pkg";\;
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     mainProgram = "pkg";
