From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/33] bison: prepare to disallow unpatched shebangs
Date: Thu, 17 Sep 2026 10:09:05 +0000
Message-ID: <564161.patch.4ab4ec7a54f3@nixpkgs.nixlore.dev>
In-Reply-To: <564161@nixpkgs.nixlore.dev>
References: <564161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564161/commits/4ab4ec7a54f3b9194482709c95070b5b4c633207
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the manual patching to preFixup, assert that the automatic
patching hasn't touched it (it shouldn't touch anything that's
already in the nix store).
---
 pkgs/by-name/bi/bison/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bison/package.nix b/pkgs/by-name/bi/bison/package.nix
index b108cc896905..93f24d6968d5 100644
--- a/pkgs/by-name/bi/bison/package.nix
+++ b/pkgs/by-name/bi/bison/package.nix
@@ -40,8 +40,19 @@ stdenv.mkDerivation (finalAttrs: {
   # there's a /bin/sh shebang in bin/yacc which when no strictDeps is patched with the build stdenv shell
   # however when cross-compiling it would still be patched with the build stdenv shell which would be wrong
   # cannot add bash to buildInputs due to infinite recursion
-  postFixup = lib.optionalString (lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) ''
+  preFixup = lib.optionalString (lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) ''
     patchShebangs --build $out/bin/yacc
+    yaccBefore="$(head -n1 $out/bin/yacc)"
+  '';
+
+  postFixup = lib.optionalString (lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) ''
+    # Sanity check
+    if [ "$(head -n1 $out/bin/yacc)" != "$yaccBefore" ]; then
+        echo "error: interpreter line for $out/bin/yacc changed by automatic patchShebangs"
+        echo "    $yaccBefore"
+        echo "--> $(head -n1 $out/bin/yacc)"
+        false
+    fi
   '';
 
   enableParallelBuilding = true;
