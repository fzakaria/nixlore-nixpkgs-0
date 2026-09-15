From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcap: enable structuredAttrs, modernize
Date: Tue, 15 Sep 2026 00:18:21 +0000
Message-ID: <563383.patch.ff5d18dbb3a8@nixpkgs.nixlore.dev>
In-Reply-To: <563383@nixpkgs.nixlore.dev>
References: <563383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563383/commits/ff5d18dbb3a8e62fdc49e47fe18c612d15979c6f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcap/package.nix | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/libcap/package.nix b/pkgs/by-name/li/libcap/package.nix
index 19dc58048530..9eb3ac8adfdc 100644
--- a/pkgs/by-name/li/libcap/package.nix
+++ b/pkgs/by-name/li/libcap/package.nix
@@ -28,12 +28,12 @@
 
 assert usePam -> pam != null;
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libcap";
   version = "2.78";
 
   src = fetchurl {
-    url = "mirror://kernel/linux/libs/security/linux-privs/libcap2/${pname}-${version}.tar.xz";
+    url = "mirror://kernel/linux/libs/security/linux-privs/libcap2/libcap-${finalAttrs.version}.tar.xz";
     hash = "sha256-DWIeVi/ZMsz2e5Zg+wGORopoPXuCdUHfJ4EyKMmWuxE=";
   };
 
@@ -79,23 +79,24 @@ stdenv.mkDerivation rec {
     patchShebangs ./progs/mkcapshdoc.sh
 
     # use full path to bash
-    substituteInPlace progs/capsh.c --replace "/bin/bash" "${runtimeShell}"
+    substituteInPlace progs/capsh.c \
+      --replace-fail "/bin/bash" "${runtimeShell}"
 
     # set prefixes
     substituteInPlace Make.Rules \
-      --replace 'prefix=/usr' "prefix=$lib" \
-      --replace 'exec_prefix=' "exec_prefix=$out" \
-      --replace 'lib_prefix=$(exec_prefix)' "lib_prefix=$lib" \
-      --replace 'inc_prefix=$(prefix)' "inc_prefix=$dev" \
-      --replace 'man_prefix=$(prefix)' "man_prefix=$doc"
+      --replace-fail 'prefix=/usr' "prefix=$lib" \
+      --replace-fail 'exec_prefix=' "exec_prefix=$out" \
+      --replace-fail 'lib_prefix=$(exec_prefix)' "lib_prefix=$lib" \
+      --replace-fail 'inc_prefix=$(prefix)' "inc_prefix=$dev" \
+      --replace-fail 'man_prefix=$(prefix)' "man_prefix=$doc"
   '';
 
   installFlags = [ "RAISE_SETFCAP=no" ];
 
   postInstall = ''
     ${lib.optionalString (!isStatic) ''rm "$lib"/lib/*.a''}
-    mkdir -p "$doc/share/doc/${pname}-${version}"
-    cp License "$doc/share/doc/${pname}-${version}/"
+    mkdir -p "$doc/share/doc/libcap-${finalAttrs.version}"
+    cp License "$doc/share/doc/libcap-${finalAttrs.version}/"
   ''
   + lib.optionalString usePam ''
     mkdir -p "$pam/lib/security"
@@ -126,6 +127,8 @@ stdenv.mkDerivation rec {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library for working with POSIX capabilities";
     homepage = "https://sites.google.com/site/fullycapable";
@@ -135,6 +138,6 @@ stdenv.mkDerivation rec {
       "libcap"
       "libpsx"
     ];
-    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "libcap_project" version;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "libcap_project" finalAttrs.version;
   };
-}
+})
