From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnupg1compat: nixfmt
Date: Sun, 08 Feb 2026 12:55:26 +0000
Message-ID: <488323.patch.203d604c068f@nixpkgs.nixlore.dev>
In-Reply-To: <488323@nixpkgs.nixlore.dev>
References: <488323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488323/commits/203d604c068f472a2d4e55b52677cebbc4924038
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/1compat.nix | 42 ++++++++++++++-------------
 1 file changed, 22 insertions(+), 20 deletions(-)

diff --git a/pkgs/tools/security/gnupg/1compat.nix b/pkgs/tools/security/gnupg/1compat.nix
index 69d786f9d9a2..c6556533ea49 100644
--- a/pkgs/tools/security/gnupg/1compat.nix
+++ b/pkgs/tools/security/gnupg/1compat.nix
@@ -10,28 +10,30 @@ stdenv.mkDerivation {
   pname = "gnupg1compat";
   inherit (gnupg) version outputs;
 
-  builder = writeScript "gnupg1compat-builder" (''
-    PATH=${coreutils}/bin
-  ''
-  # First symlink all top-level dirs, output per output
-  + lib.concatMapStringsSep "\n" (o: ''
-    mkdir -p ''$${o}
-    ln -s "${gnupg.${o}}/"* ''$${o}
-  '') gnupg.outputs
-  + ''
+  builder = writeScript "gnupg1compat-builder" (
+    ''
+      PATH=${coreutils}/bin
+    ''
+    # First symlink all top-level dirs, output per output
+    + lib.concatMapStringsSep "\n" (o: ''
+      mkdir -p ''$${o}
+      ln -s "${gnupg.${o}}/"* ''$${o}
+    '') gnupg.outputs
+    + ''
 
-    # Replace bin with directory and symlink it contents
-    rm ''${!outputBin}/bin
-    mkdir -p ''${!outputBin}/bin
-    ln -s "${lib.getBin gnupg}/bin/"* ''${!outputBin}/bin
+      # Replace bin with directory and symlink it contents
+      rm ''${!outputBin}/bin
+      mkdir -p ''${!outputBin}/bin
+      ln -s "${lib.getBin gnupg}/bin/"* ''${!outputBin}/bin
 
-    # Add symlinks for any executables that end in 2 and lack any non-*2 version
-    for f in ''${!outputBin}/bin/*2; do
-      [[ -x $f ]] || continue # ignore failed globs and non-executable files
-      [[ -e ''${f%2} ]] && continue # ignore commands that already have non-*2 versions
-      ln -s -- "''${f##*/}" "''${f%2}"
-    done
-  '');
+      # Add symlinks for any executables that end in 2 and lack any non-*2 version
+      for f in ''${!outputBin}/bin/*2; do
+        [[ -x $f ]] || continue # ignore failed globs and non-executable files
+        [[ -e ''${f%2} ]] && continue # ignore commands that already have non-*2 versions
+        ln -s -- "''${f##*/}" "''${f%2}"
+      done
+    ''
+  );
 
   meta = gnupg.meta // {
     description = gnupg.meta.description + " with symbolic links for gpg and gpgv";
