From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libcap: cleaner packaging
Date: Tue, 29 Jul 2025 00:12:21 +0000
Message-ID: <429225.patch.aff01bee924c@nixpkgs.nixlore.dev>
In-Reply-To: <429225@nixpkgs.nixlore.dev>
References: <429225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429225/commits/aff01bee924c1e37d0d7db47391713bc4f0c7d6c
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- enable `strictDeps`
- use `lib.enableFeature` where applicable
- sort package lists alphabetically
---
 pkgs/by-name/li/libpcap/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/libpcap/package.nix b/pkgs/by-name/li/libpcap/package.nix
index 09b5ae0013c5..44b0b630814f 100644
--- a/pkgs/by-name/li/libpcap/package.nix
+++ b/pkgs/by-name/li/libpcap/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  flex,
   bison,
   bluez,
+  fetchurl,
+  flex,
   libnl,
   libxcrypt,
   pkg-config,
@@ -16,13 +16,13 @@
 
   # for passthru.tests
   ettercap,
+  haskellPackages,
   nmap,
   ostinato,
+  python3,
   tcpreplay,
   vde2,
   wireshark,
-  python3,
-  haskellPackages,
 }:
 
 stdenv.mkDerivation rec {
@@ -40,8 +40,8 @@ stdenv.mkDerivation rec {
     ++ lib.optionals withRemote [ libxcrypt ];
 
   nativeBuildInputs = [
-    flex
     bison
+    flex
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
 
@@ -49,16 +49,12 @@ stdenv.mkDerivation rec {
   # work in pure build environments.
   configureFlags = [
     "--with-pcap=${if stdenv.hostPlatform.isLinux then "linux" else "bpf"}"
+    (lib.enableFeature withBluez "bluetooth")
+    (lib.enableFeature withRemote "remote")
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "--disable-universal"
   ]
-  ++ lib.optionals withBluez [
-    "--enable-bluetooth"
-  ]
-  ++ lib.optionals withRemote [
-    "--enable-remote"
-  ]
   ++ lib.optionals (stdenv.hostPlatform == stdenv.buildPlatform) [ "ac_cv_linux_vers=2" ];
 
   postInstall = ''
@@ -68,6 +64,7 @@ stdenv.mkDerivation rec {
   '';
 
   enableParallelBuilding = true;
+  strictDeps = true;
 
   passthru.tests = {
     inherit
