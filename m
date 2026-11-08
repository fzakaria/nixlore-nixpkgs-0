From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libosmoabis: make ortp dependency conditional and disable by default
Date: Sun, 08 Nov 2026 14:43:56 +0000
Message-ID: <584964.patch.a2a6208306bc@nixpkgs.nixlore.dev>
In-Reply-To: <584964@nixpkgs.nixlore.dev>
References: <584964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584964/commits/a2a6208306bcdfb7bfe37013355a70323fc76747
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linphonePackages.ortp relies on an insecure mbedtls version that breaks libosmoabis.
---
 pkgs/by-name/li/libosmoabis/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libosmoabis/package.nix b/pkgs/by-name/li/libosmoabis/package.nix
index 21d924699ce2..8936bf5f10a9 100644
--- a/pkgs/by-name/li/libosmoabis/package.nix
+++ b/pkgs/by-name/li/libosmoabis/package.nix
@@ -6,6 +6,8 @@
   pkg-config,
   libosmocore,
   libosmo-netif,
+  # some linphone packages are marked as insecure
+  enableOrtp ? false,
   linphonePackages,
 }:
 
@@ -20,7 +22,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-VIUEP0fOfahGq0jCJWRiaBYd+rZRSFqjyR0i7a0Rvg0=";
   };
 
-  configureFlags = [ "enable_dahdi=false" ];
+  configureFlags = [
+    "enable_dahdi=false"
+  ]
+  ++ lib.optional (!enableOrtp) "--disable-ortp";
 
   postPatch = ''
     echo "${finalAttrs.version}" > .tarball-version
@@ -34,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libosmocore
     libosmo-netif
+  ]
+  ++ lib.optionals enableOrtp [
     linphonePackages.ortp
     linphonePackages.bctoolbox
   ];
