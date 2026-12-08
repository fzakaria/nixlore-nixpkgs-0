From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] strongswan: cleanup features
Date: Tue, 08 Dec 2026 01:12:29 +0000
Message-ID: <599040.patch.b1583740b8bb@nixpkgs.nixlore.dev>
In-Reply-To: <599040@nixpkgs.nixlore.dev>
References: <599040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599040/commits/b1583740b8bb9e76cdeb79af2db7675d82a095e0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (GPT-6.2 Sol)
(cherry picked from commit c8b4b97d7f1f81cb1d3c5ae6825e7f415738e1da)
---
 pkgs/by-name/st/strongswan/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/st/strongswan/package.nix b/pkgs/by-name/st/strongswan/package.nix
index 45b847c8406d..a3751ea044c8 100644
--- a/pkgs/by-name/st/strongswan/package.nix
+++ b/pkgs/by-name/st/strongswan/package.nix
@@ -17,7 +17,6 @@
   libcap,
   systemdLibs,
   tpm2-tss,
-  libxml2,
   pam,
   iptables,
   trousers,
@@ -42,7 +41,6 @@ let
 
     farp = stdenv.hostPlatform.isLinux;
     dhcp = stdenv.hostPlatform.isLinux;
-    af-alg = stdenv.hostPlatform.isLinux;
     resolve = stdenv.hostPlatform.isLinux;
     scripts = stdenv.hostPlatform.isLinux;
     connmark = stdenv.hostPlatform.isLinux;
@@ -51,13 +49,11 @@ let
 
     aesni = stdenv.hostPlatform.isx86_64;
     rdrand = stdenv.hostPlatform.isx86_64;
-    padlock = stdenv.hostPlatform.system == "i686-linux";
 
     kernel-pfkey = stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD;
     kernel-pfroute = stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD;
     kernel-libipsec = stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD;
 
-    keychain = false; # breaks build
     osx-attr = stdenv.hostPlatform.isDarwin;
 
     ml = true;
@@ -104,7 +100,6 @@ let
 
     tnc-imc = true;
     tnc-imv = true;
-    tnc-ifmap = true;
 
     imc-os = true;
     imv-os = true;
@@ -154,7 +149,6 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional (features.curl or false) curl
     ++ lib.optional (features.systemd or false) systemdLibs
     ++ lib.optional stdenv.hostPlatform.isLinux libcap
-    ++ lib.optional (features.tnc-ifmap or false) libxml2
     ++ lib.optional (features.xauth-pam or false) pam
     ++ lib.optional (features.forecast or false || features.connmark or false) iptables
     ++ lib.optional (features.tss-trousers or false) trousers
