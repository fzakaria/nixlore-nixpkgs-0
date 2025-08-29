From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] x3270: 4.3ga8 -> 4.4ga6
Date: Fri, 29 Aug 2025 02:18:32 +0000
Message-ID: <438092.patch.dec6dc5d0b58@nixpkgs.nixlore.dev>
In-Reply-To: <438092@nixpkgs.nixlore.dev>
References: <438092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438092/commits/dec6dc5d0b580eaad7825856ddc64bcaaa10b4d7
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x3/x3270/package.nix | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/x3/x3270/package.nix b/pkgs/by-name/x3/x3270/package.nix
index 896bd6420c62..4cd7e1a1bf14 100644
--- a/pkgs/by-name/x3/x3270/package.nix
+++ b/pkgs/by-name/x3/x3270/package.nix
@@ -19,22 +19,27 @@
   tcl,
   ncurses,
   openssl,
+  python3,
   readline,
 }:
 let
   majorVersion = "4";
-  minorVersion = "3";
-  versionSuffix = "ga8";
+  minorVersion = "4";
+  versionSuffix = "ga6";
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "x3270";
   version = "${majorVersion}.${minorVersion}${versionSuffix}";
 
   src = fetchurl {
-    url = "http://x3270.bgp.nu/download/0${majorVersion}.0${minorVersion}/suite3270-${version}-src.tgz";
-    sha256 = "sha256-gcC6REfZentIPEDhGznUSYu8mvVfpPeMz/Bks+N43Fk=";
+    url = "http://x3270.bgp.nu/download/0${majorVersion}.0${minorVersion}/suite3270-${finalAttrs.version}-src.tgz";
+    hash = "sha256-hDju5ZeVzTv78ZYwUzabmqMK9rheTZJ7clTSTpkkM7E=";
   };
 
+  postPatch = ''
+    patchShebangs .
+  '';
+
   buildFlags = lib.optional stdenv.hostPlatform.isLinux "unix";
 
   configureFlags = lib.optionals stdenv.hostPlatform.isDarwin [
@@ -44,13 +49,22 @@ stdenv.mkDerivation rec {
     "--enable-tcl3270"
   ];
 
+  preBuild = ''
+    if [ -n "$SOURCE_DATE_EPOCH" ]; then
+      export SOURCE_DATE_EPOCH="$(date -u -d "@$SOURCE_DATE_EPOCH" '+%a %b %d %H:%M:%S UTC %Y')"
+    fi
+  '';
+
   postBuild = ''
     make install.man
   '';
 
   pathsToLink = [ "/share/man" ];
 
-  nativeBuildInputs = [ m4 ];
+  nativeBuildInputs = [
+    m4
+    python3
+  ];
   buildInputs = [
     expat
     libX11
@@ -80,4 +94,4 @@ stdenv.mkDerivation rec {
     license = licenses.bsd3;
     maintainers = [ maintainers.anna328p ];
   };
-}
+})
