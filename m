From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnupg{24,1compat}: split info, man & doc outputs
Date: Sun, 08 Feb 2026 12:55:25 +0000
Message-ID: <488323.patch.828ff2e41720@nixpkgs.nixlore.dev>
In-Reply-To: <488323@nixpkgs.nixlore.dev>
References: <488323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488323/commits/828ff2e4172018bd25796b62ad1b8f0f2c342cf8
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/1compat.nix | 25 +++++++++++++++----------
 pkgs/tools/security/gnupg/24.nix      |  7 +++++++
 2 files changed, 22 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/security/gnupg/1compat.nix b/pkgs/tools/security/gnupg/1compat.nix
index 040ce178c3b8..69d786f9d9a2 100644
--- a/pkgs/tools/security/gnupg/1compat.nix
+++ b/pkgs/tools/security/gnupg/1compat.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   gnupg,
   coreutils,
@@ -7,26 +8,30 @@
 
 stdenv.mkDerivation {
   pname = "gnupg1compat";
-  version = gnupg.version;
+  inherit (gnupg) version outputs;
 
-  builder = writeScript "gnupg1compat-builder" ''
+  builder = writeScript "gnupg1compat-builder" (''
     PATH=${coreutils}/bin
-    # First symlink all top-level dirs
-    mkdir -p $out
-    ln -s "${gnupg}/"* $out
+  ''
+  # First symlink all top-level dirs, output per output
+  + lib.concatMapStringsSep "\n" (o: ''
+    mkdir -p ''$${o}
+    ln -s "${gnupg.${o}}/"* ''$${o}
+  '') gnupg.outputs
+  + ''
 
     # Replace bin with directory and symlink it contents
-    rm $out/bin
-    mkdir -p $out/bin
-    ln -s "${gnupg}/bin/"* $out/bin
+    rm ''${!outputBin}/bin
+    mkdir -p ''${!outputBin}/bin
+    ln -s "${lib.getBin gnupg}/bin/"* ''${!outputBin}/bin
 
     # Add symlinks for any executables that end in 2 and lack any non-*2 version
-    for f in $out/bin/*2; do
+    for f in ''${!outputBin}/bin/*2; do
       [[ -x $f ]] || continue # ignore failed globs and non-executable files
       [[ -e ''${f%2} ]] && continue # ignore commands that already have non-*2 versions
       ln -s -- "''${f##*/}" "''${f%2}"
     done
-  '';
+  '');
 
   meta = gnupg.meta // {
     description = gnupg.meta.description + " with symbolic links for gpg and gpgv";
diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
index e2ffda108211..7c54fe082ac3 100644
--- a/pkgs/tools/security/gnupg/24.nix
+++ b/pkgs/tools/security/gnupg/24.nix
@@ -167,6 +167,13 @@ stdenv.mkDerivation rec {
   ++ lib.optional withTpm2Tss "--with-tss=intel"
   ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-ccid-driver";
 
+  outputs = [
+    "out"
+    "info"
+    "man"
+    "doc"
+  ];
+
   postInstall =
     if enableMinimal then
       ''
