From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] beyond-identity: 2.97.0-0 -> 2.108.0-3
Date: Mon, 19 Oct 2026 12:30:43 +0000
Message-ID: <575981.patch.6bb77fcaf8f1@nixpkgs.nixlore.dev>
In-Reply-To: <575981@nixpkgs.nixlore.dev>
References: <575981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575981/commits/6bb77fcaf8f1d8c465683b1b9540255491baecce
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The launcher now reads a signed config from
opt/beyond-identity/etc/config.jwt, so install that directory as well.

patchelf 0.19 fails on the new byndid binary ("data offset extends past
file end"). Patching is not needed since the package runs inside
buildFHSEnv, which provides the dynamic linker and libraries at their
FHS paths, so drop the patchelf call and the now unused libPath.
---
 pkgs/by-name/be/beyond-identity/package.nix | 22 +++------------------
 1 file changed, 3 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/be/beyond-identity/package.nix b/pkgs/by-name/be/beyond-identity/package.nix
index d87ccd7e832f..f53a24c97ae9 100644
--- a/pkgs/by-name/be/beyond-identity/package.nix
+++ b/pkgs/by-name/be/beyond-identity/package.nix
@@ -16,17 +16,7 @@
 
 let
   pname = "beyond-identity";
-  version = "2.97.0-0";
-  libPath = lib.makeLibraryPath [
-    glib
-    glibc
-    openssl
-    tpm2-tss
-    gtk3
-    gnome-keyring
-    polkit
-    polkit_gnome
-  ];
+  version = "2.108.0-3";
   meta = {
     description = "Passwordless MFA identities for workforces, customers, and developers";
     homepage = "https://www.beyondidentity.com";
@@ -45,7 +35,7 @@ let
 
     src = fetchurl {
       url = "https://packages.beyondidentity.com/public/linux-authenticator/deb/ubuntu/pool/focal/main/b/be/${pname}_${version}/${pname}_${version}_amd64.deb";
-      hash = "sha512-aOQi0hG7AZ3lIAPCDgGAjqVmNCuqFC62CjI9XPLBpvbxBgr2yi7alP952i31MufzzruzVweoQb8SWgNIHq/zIw==";
+      hash = "sha512-ehpxjuf+vAoghTcSbtasI5IMi2/lQ26DUrpxQEJL/9XfPY95JYQZ/LJkOo4/pW+LR9n6fX6zgeNm60j29PzKtA==";
     };
 
     nativeBuildInputs = [
@@ -62,7 +52,7 @@ let
       rm -rf usr/share/doc
 
       cp -ar usr/{bin,share} $out
-      cp -ar opt/beyond-identity/bin $out/opt/beyond-identity
+      cp -ar opt/beyond-identity/{bin,etc} $out/opt/beyond-identity
 
       ln -s $out/opt/beyond-identity/bin/* $out/bin/
     '';
@@ -81,12 +71,6 @@ let
         $out/bin/beyond-identity \
         --replace /opt/ $out/opt/ \
         --replace /usr/bin/gtk-launch ${gtk3}/bin/gtk-launch
-
-      patchelf \
-        --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-        --set-rpath "${libPath}" \
-        --force-rpath \
-        $out/bin/byndid
     '';
   };
 in
