From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] ivpn-service: 3.15.6 -> 3.15.13
Date: Thu, 22 Oct 2026 22:07:23 +0000
Message-ID: <577550.patch.f7dc1b94a204@nixpkgs.nixlore.dev>
In-Reply-To: <577550@nixpkgs.nixlore.dev>
References: <577550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577550/commits/f7dc1b94a204263c53a342b088c3091ec52b795e
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bcc95dfe4b8d71eaf6bb136d36a421ff8846d98c)
---
 pkgs/by-name/iv/ivpn-service/package.nix | 37 +++---------------------
 1 file changed, 4 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/iv/ivpn-service/package.nix b/pkgs/by-name/iv/ivpn-service/package.nix
index f318607f304c..7eae387ebe1a 100644
--- a/pkgs/by-name/iv/ivpn-service/package.nix
+++ b/pkgs/by-name/iv/ivpn-service/package.nix
@@ -17,11 +17,11 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "ivpn-service";
-  version = "3.15.6";
+  version = "3.15.13";
 
   buildInputs = [
     wirelesstools
-    (finalAttrs.passthru.liboqs)
+    liboqs
   ];
   nativeBuildInputs = [ makeWrapper ];
 
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
     owner = "ivpn";
     repo = "desktop-app";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C24klcr10i0lki74eNfJ4bappdIttp3S4FGg1wkAGcY=";
+    hash = "sha256-F5MhJ09ioqL4Xf4r2cdXUKmkK8ebj/qRFWfxKuodH3k=";
   };
 
   strictDeps = true;
@@ -37,7 +37,7 @@ buildGoModule (finalAttrs: {
 
   modRoot = "daemon";
   subPackages = [ "." ];
-  vendorHash = "sha256-YDvZVmResoieSBIp/yuZDvI9GSz3M6Bi5KksHOljuR0=";
+  vendorHash = "sha256-tygPc2hyKfiA3mTOlQMi97Zd/Ka1AtYbZqYOTmHZISA=";
 
   proxyVendor = true; # .c file
 
@@ -108,35 +108,6 @@ buildGoModule (finalAttrs: {
       }
   '';
 
-  # IVPN pins this to an older incompatible version, so we vendor it at that
-  # Lives in passthru so end-users can override it
-  passthru.liboqs = liboqs.overrideAttrs (
-    final: prev: {
-      version = "0.10.0";
-      src = fetchFromGitHub {
-        owner = "open-quantum-safe";
-        repo = "liboqs";
-        tag = "${final.version}";
-        hash = "sha256-BFDa5NUr02lFPcT4Hnb2rjGAi+2cXvh1SHLfqX/zLlI=";
-      };
-      # the main derivations patches don't apply onto the older version
-      patches = [ ];
-      # manually do what the main derivations pkg-config patch does (unbreak invalid path)
-      postPatch = ''
-        substituteInPlace src/liboqs.pc.in \
-          --replace-fail 'libdir=''${prefix}/@CMAKE_INSTALL_LIBDIR@' \
-          'libdir=@CMAKE_INSTALL_FULL_LIBDIR@' \
-          --replace-fail 'includedir=''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@' \
-          'includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@'
-      '';
-      # This matches IVPNs build script at $src/daemon/References/common/kem-helper/build.sh
-      cmakeFlags = (prev.cmakeFlags or [ ]) ++ [
-        "-DOQS_USE_OPENSSL=OFF"
-        "-DOQS_MINIMAL_BUILD=KEM_kyber_1024;KEM_classic_mceliece_348864"
-      ];
-    }
-  );
-
   meta = {
     description = "Official IVPN Desktop app service daemon";
     homepage = "https://www.ivpn.net/apps";
