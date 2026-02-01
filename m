From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] libselinux: fix cross with Python
Date: Sun, 01 Feb 2026 03:03:41 +0000
Message-ID: <485821.patch.b326d093da32@nixpkgs.nixlore.dev>
In-Reply-To: <485821@nixpkgs.nixlore.dev>
References: <485821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485821/commits/b326d093da322ff6d48f52c5444b4608bf558b31
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libselinux/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
index 6c97b376dc75..ec5541dfd304 100644
--- a/pkgs/by-name/li/libselinux/package.nix
+++ b/pkgs/by-name/li/libselinux/package.nix
@@ -12,7 +12,7 @@
   fts,
 }:
 
-assert enablePython -> swig != null && python3 != null;
+assert enablePython -> swig != null && python3 != null && !stdenv.hostPlatform.isStatic;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libselinux";
@@ -103,6 +103,19 @@ stdenv.mkDerivation (finalAttrs: {
   preFixup = lib.optionalString enablePython ''
     mv $out/${python3.sitePackages}/selinux/* $py/${python3.sitePackages}/selinux/
     rm -rf $out/lib/python*
+
+    # We need to fix this symlink so it's named correctly for cross compiles.
+    # e.g. the Makefile would put _selinux.cpython-313-x86_64-linux-gnu.so -> selinux/_selinux.cpython-313-x86_64-linux-gnu.so
+    # here on a cross compile for aarch64, but put the aarch64 file in the selinux directory
+    pushd .
+    cd $py/${python3.sitePackages}
+    [ -f "$(ls selinux/_selinux.*${stdenv.hostPlatform.extensions.sharedLibrary})" ] || {
+      echo "selinux shared library not found!" >&2
+      exit 1
+    }
+    rm -vf _selinux.*${stdenv.hostPlatform.extensions.sharedLibrary}
+    ln -vsf selinux/_selinux.*${stdenv.hostPlatform.extensions.sharedLibrary}
+    popd
   '';
 
   meta = removeAttrs libsepol.meta [ "outputsToInstall" ] // {
