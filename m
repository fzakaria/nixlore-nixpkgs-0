From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsmasq: libidn -> libidn2
Date: Wed, 24 Jun 2026 23:00:34 +0000
Message-ID: <535096.patch.3be23fbab109@nixpkgs.nixlore.dev>
In-Reply-To: <535096@nixpkgs.nixlore.dev>
References: <535096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535096/commits/3be23fbab1099ddc3d50185d0e64e9cc488be00d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream libidn recommends migrating to libidn2 wherever possible,
see https://codeberg.org/libidn/libidn. dnsmasq supports building
against libidn2, and the upstream debian packaging does so as well:
https://thekelleys.org.uk/gitweb-noai/?p=dnsmasq-debian.git;a=blob;f=debian/control;h=211c8fa5a3d9a26e8ef41763f37afa20cce24bcc;hb=HEAD#l10
thus, we should probably do the same.
---
 pkgs/by-name/dn/dnsmasq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dnsmasq/package.nix b/pkgs/by-name/dn/dnsmasq/package.nix
index c46aee2aebeb..e757543b412a 100644
--- a/pkgs/by-name/dn/dnsmasq/package.nix
+++ b/pkgs/by-name/dn/dnsmasq/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   pkg-config,
   nettle,
-  libidn,
+  libidn2,
   libnetfilter_conntrack,
   nftables,
   buildPackages,
@@ -16,7 +16,7 @@
 let
   copts = lib.concatStringsSep " " (
     [
-      "-DHAVE_IDN"
+      "-DHAVE_LIBIDN2"
       "-DHAVE_DNSSEC"
     ]
     ++ lib.optionals dbusSupport [
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     nettle
-    libidn
+    libidn2
   ]
   ++ lib.optionals dbusSupport [ dbus ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
