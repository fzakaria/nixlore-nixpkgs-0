From: "djmaxus" <44438314+djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio: hdiutil -> back to _7zz
Date: Sat, 04 Jul 2026 23:13:11 +0000
Message-ID: <538530.patch.cc6ad9e29781@nixpkgs.nixlore.dev>
In-Reply-To: <538530@nixpkgs.nixlore.dev>
References: <538530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538530/commits/cc6ad9e297818dafa6fea7911ecef6eb43543bb3
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes #537765

* hdiutil is ourside the sandbox
* it was chosen in an attempt to preserve xattr's
* when put to the test, it didn't:
  ```
  nix-shell -A lmstudio
  cd $(mktemp -d)
  unpackPhase
  xattr -lr LM\ Studio.app
  ```

So, I just brought back _7zz
with flags to omit warnings.
Same result of `xattr -lr`.
---
 pkgs/by-name/lm/lmstudio/darwin.nix | 24 ++++++------------------
 1 file changed, 6 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio/darwin.nix b/pkgs/by-name/lm/lmstudio/darwin.nix
index d857fb008c29..a2702a5e06d2 100644
--- a/pkgs/by-name/lm/lmstudio/darwin.nix
+++ b/pkgs/by-name/lm/lmstudio/darwin.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   fetchurl,
-  undmg,
   darwin,
   meta,
   pname,
@@ -9,6 +8,7 @@
   url,
   hash,
   passthru,
+  _7zz,
 }:
 stdenv.mkDerivation {
   inherit meta pname version;
@@ -18,8 +18,8 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [
-    undmg
     darwin.sigtool
+    _7zz
   ];
 
   sourceRoot = ".";
@@ -50,22 +50,10 @@ stdenv.mkDerivation {
   dontFixup = true;
 
   # undmg doesn't support APFS and 7zz does break the xattr. Took that approach from https://github.com/NixOS/nixpkgs/blob/a3c6ed7ad2649c1a55ffd94f7747e3176053b833/pkgs/by-name/in/insomnia/package.nix#L52
-  unpackCmd = ''
-    echo "Creating temp directory"
-    mnt=$(TMPDIR=/tmp mktemp -d -t nix-XXXXXXXXXX)
-    function finish {
-      echo "Ejecting temp directory"
-      /usr/bin/hdiutil detach $mnt -force
-      rm -rf $mnt
-    }
-    # Detach volume when receiving SIG "0"
-    trap finish EXIT
-    # Mount DMG file
-    echo "Mounting DMG file into \"$mnt\""
-    /usr/bin/hdiutil attach -nobrowse -mountpoint $mnt $curSrc
-    # Copy content to local dir for later use
-    echo 'Copying extracted content into "sourceRoot"'
-    cp -a $mnt/LM\ Studio.app $PWD/
+  # NOTE (djmaxus): even with hdiutil, a check `xattr -lr LM\ Studio.app` returns nothing,
+  # meaning that xattrs are lost anyway? So, I brought back simple 7zip unpacking
+  unpackPhase = ''
+    7zz x -snld $src
   '';
 
   inherit passthru;
