From: "Tom Cumming" <mail@tomcumming.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] purescript: 0.15.15 -> v0.15.16
Date: Fri, 10 Apr 2026 17:34:06 +0000
Message-ID: <508691.patch.e2d3c2c4423d@nixpkgs.nixlore.dev>
In-Reply-To: <508691@nixpkgs.nixlore.dev>
References: <508691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508691/commits/e2d3c2c4423da8b54da93483b6110ab012c9cd88
X-GitHub-Login: tomcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove patchelf as binaries are now statically linked.
---
 .../purescript/purescript/default.nix         | 21 ++++---------------
 .../compilers/purescript/purescript/update.sh |  5 -----
 2 files changed, 4 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/compilers/purescript/purescript/default.nix b/pkgs/development/compilers/purescript/purescript/default.nix
index a060945dd550..c105b3ab47a2 100644
--- a/pkgs/development/compilers/purescript/purescript/default.nix
+++ b/pkgs/development/compilers/purescript/purescript/default.nix
@@ -10,21 +10,9 @@
 # from justinwoo/easy-purescript-nix
 # https://github.com/justinwoo/easy-purescript-nix/blob/d383972c82620a712ead4033db14110497bc2c9c/purs.nix
 
-let
-  dynamic-linker = stdenv.cc.bintools.dynamicLinker;
-
-  patchelf =
-    libPath:
-    lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-      chmod u+w $PURS
-      patchelf --interpreter ${dynamic-linker} --set-rpath ${libPath} $PURS
-      chmod u-w $PURS
-    '';
-
-in
 stdenv.mkDerivation rec {
   pname = "purescript";
-  version = "0.15.15";
+  version = "0.15.16";
 
   # These hashes can be updated automatically by running the ./update.sh script.
   src =
@@ -33,15 +21,15 @@ stdenv.mkDerivation rec {
       sources = {
         "x86_64-linux" = fetchurl {
           url = url + "linux64.tar.gz";
-          sha256 = "1w4jgjpfhaw3gkx9sna64lq9m030x49w4lwk01ik5ci0933imzj3";
+          sha256 = "08lfyddh914z7v2ph6im88g9hjvs6z60ldfmiyg5252fibxrxnj4";
         };
         "aarch64-linux" = fetchurl {
           url = url + "linux-arm64.tar.gz";
-          sha256 = "1ws5h337xq0l06zrs9010h6wj2hq5cqk5ikp9arq7hj7lxf43vn5";
+          sha256 = "1wr7m59v7nakyzgnq2rbm4a8x0dm8arlx0lhi9hwkn70qv2m7ldq";
         };
         "aarch64-darwin" = fetchurl {
           url = url + "macos-arm64.tar.gz";
-          sha256 = "0bi231z1yhb7kjfn228wjkj6rv9lgpagz9f4djr2wy3kqgck4xg0";
+          sha256 = "1i7w6a9j1k3v1c20g9jxd2v2jr7nsx54lp02zdhc5vr6w89mmwb3";
         };
       };
     in
@@ -60,7 +48,6 @@ stdenv.mkDerivation rec {
     PURS="$out/bin/purs"
 
     install -D -m555 -T purs $PURS
-    ${patchelf libPath}
   ''
   + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     mkdir -p $out/share/bash-completion/completions
diff --git a/pkgs/development/compilers/purescript/purescript/update.sh b/pkgs/development/compilers/purescript/purescript/update.sh
index 0834fbf5d1dc..9c8dac7f7f33 100755
--- a/pkgs/development/compilers/purescript/purescript/update.sh
+++ b/pkgs/development/compilers/purescript/purescript/update.sh
@@ -29,10 +29,6 @@ old_linux_arm_version_hash="$(nix-prefetch-url "https://github.com/purescript/pu
 echo "v${old_version} linux tarball hash (current version): $old_linux_arm_version_hash"
 new_linux_arm_version_hash="$(nix-prefetch-url "https://github.com/purescript/purescript/releases/download/v${new_version}/linux-arm64.tar.gz")"
 echo "v${new_version} linux tarball hash: $new_linux_arm_version_hash"
-old_darwin_version_hash="$(nix-prefetch-url "https://github.com/purescript/purescript/releases/download/v${old_version}/macos.tar.gz")"
-echo "v${old_version} darwin tarball hash (current version): $old_darwin_version_hash"
-new_darwin_version_hash="$(nix-prefetch-url "https://github.com/purescript/purescript/releases/download/v${new_version}/macos.tar.gz")"
-echo "v${new_version} darwin tarball hash: $new_darwin_version_hash"
 old_darwin_arm_version_hash="$(nix-prefetch-url "https://github.com/purescript/purescript/releases/download/v${old_version}/macos-arm64.tar.gz")"
 echo "v${old_version} darwin arm tarball hash (current version): $old_darwin_arm_version_hash"
 new_darwin_arm_version_hash="$(nix-prefetch-url "https://github.com/purescript/purescript/releases/download/v${new_version}/macos-arm64.tar.gz")"
@@ -42,7 +38,6 @@ echo
 echo "Replacing version and hashes in ${purescript_derivation_file}."
 sed -i -e "s/${old_linux_version_hash}/${new_linux_version_hash}/" "$purescript_derivation_file"
 sed -i -e "s/${old_linux_arm_version_hash}/${new_linux_arm_version_hash}/" "$purescript_derivation_file"
-sed -i -e "s/${old_darwin_version_hash}/${new_darwin_version_hash}/" "$purescript_derivation_file"
 sed -i -e "s/${old_darwin_arm_version_hash}/${new_darwin_arm_version_hash}/" "$purescript_derivation_file"
 sed -i -e "s/${old_version}/${new_version}/" "$purescript_derivation_file"
 echo
