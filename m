From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strongswan: enable libcap support
Date: Mon, 19 Oct 2026 22:10:48 +0000
Message-ID: <576137.patch.63804d195847@nixpkgs.nixlore.dev>
In-Reply-To: <576137@nixpkgs.nixlore.dev>
References: <576137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576137/commits/63804d1958478e8ffc086e3b1960525fc609cd87
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strongswan/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/st/strongswan/package.nix b/pkgs/by-name/st/strongswan/package.nix
index 203280e304ff..adc087f8ded9 100644
--- a/pkgs/by-name/st/strongswan/package.nix
+++ b/pkgs/by-name/st/strongswan/package.nix
@@ -14,6 +14,7 @@
   networkmanager,
   openresolv,
   glib,
+  libcap,
   systemdLibs,
   tpm2-tss,
   libxml2,
@@ -152,6 +153,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional (features.openssl or false) openssl
     ++ lib.optional (features.curl or false) curl
     ++ lib.optional (features.systemd or false) systemdLibs
+    ++ lib.optional stdenv.hostPlatform.isLinux libcap
     ++ lib.optional (features.tnc-ifmap or false) libxml2
     ++ lib.optional (features.xauth-pam or false) pam
     ++ lib.optional (features.forecast or false || features.connmark or false) iptables
@@ -169,6 +171,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = (lib.mapAttrsToList (lib.flip lib.enableFeature)) features ++ [
     "--sysconfdir=/etc"
+    (lib.withFeatureAs stdenv.hostPlatform.isLinux "capabilities" "libcap")
     (lib.withFeatureAs (features.nm or false) "nm-ca-dir" "/etc/ssl/certs")
     (lib.withFeatureAs (features.systemd or false
     ) "systemdsystemunitdir" "${placeholder "out"}/etc/systemd/system")
