From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] eid-mw: use `--replace-fail`
Date: Mon, 27 Oct 2025 22:09:30 +0000
Message-ID: <456307.patch.a7c6413e5842@nixpkgs.nixlore.dev>
In-Reply-To: <456307@nixpkgs.nixlore.dev>
References: <456307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456307/commits/a7c6413e584264861e8ddaf9117093193abdb752
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eid-mw/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ei/eid-mw/package.nix b/pkgs/by-name/ei/eid-mw/package.nix
index 840d4c262466..390827b40f40 100644
--- a/pkgs/by-name/ei/eid-mw/package.nix
+++ b/pkgs/by-name/ei/eid-mw/package.nix
@@ -34,7 +34,8 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     sed 's@m4_esyscmd_s(.*,@[${version}],@' -i configure.ac
-    substituteInPlace configure.ac --replace 'p11kitcfdir=""' 'p11kitcfdir="'$out/share/p11-kit/modules'"'
+    substituteInPlace configure.ac \
+      --replace-fail 'p11kitcfdir=""' 'p11kitcfdir="'$out/share/p11-kit/modules'"'
   '';
 
   nativeBuildInputs = [
@@ -44,6 +45,7 @@ stdenv.mkDerivation rec {
     pkg-config
     makeBinaryWrapper
   ];
+
   buildInputs = [
     curl
     gtk3
@@ -62,9 +64,8 @@ stdenv.mkDerivation rec {
     ln -s ${openssl.bin}/bin openssl
     ln -s ${openssl.dev}/include openssl
     export SSL_PREFIX=$(realpath openssl)
-    substituteInPlace plugins_tools/eid-viewer/Makefile.in \
-      --replace "c_rehash" "openssl rehash"
   '';
+
   # pinentry uses hardcoded `/usr/bin/pinentry`, so use the built-in (uglier) dialogs for pinentry.
   configureFlags = [ "--disable-pinentry" ];
 
@@ -81,10 +82,11 @@ stdenv.mkDerivation rec {
     ''
       install -D ${eid-nssdb-in} $out/bin/eid-nssdb
       substituteInPlace $out/bin/eid-nssdb \
-        --replace "modutil" "${nssTools}/bin/modutil"
+        --replace-fail "modutil" "${lib.getExe' nssTools "modutil"}"
 
       rm $out/bin/about-eid-mw
-      wrapProgram $out/bin/eid-viewer --prefix XDG_DATA_DIRS : "$out/share/gsettings-schemas/$name"
+      wrapProgram $out/bin/eid-viewer \
+        --prefix XDG_DATA_DIRS : "$out/share/gsettings-schemas/$name"
     '';
 
   enableParallelBuilding = true;
