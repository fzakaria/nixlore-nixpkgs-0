From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvpn: enable strictDeps, enable structuredAttrs
Date: Mon, 30 Nov 2026 10:33:23 +0000
Message-ID: <595500.patch.528d2cba9152@nixpkgs.nixlore.dev>
In-Reply-To: <595500@nixpkgs.nixlore.dev>
References: <595500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595500/commits/528d2cba91523a5311a34bb4851a556456e1504b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openvpn/default.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/openvpn/default.nix b/pkgs/tools/networking/openvpn/default.nix
index a455c79dd231..122f6d05b020 100644
--- a/pkgs/tools/networking/openvpn/default.nix
+++ b/pkgs/tools/networking/openvpn/default.nix
@@ -5,6 +5,7 @@
   pkg-config,
   libcap_ng,
   libnl,
+  bashNonInteractive,
   lz4,
   lzo,
   openssl,
@@ -20,13 +21,23 @@
 }:
 
 let
-  inherit (lib) optional optionals optionalString;
+  inherit (lib)
+    optional
+    optionals
+    optionalString
+    optionalAttrs
+    ;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvpn";
   version = "2.6.23";
 
-  SYSTEMD_ASK_PASSWORD = optionalString useSystemd "${systemd}/bin/systemd-ask-password";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  env = optionalAttrs useSystemd {
+    SYSTEMD_ASK_PASSWORD = "${systemd}/bin/systemd-ask-password";
+  };
 
   src = fetchurl {
     url = "https://swupdate.openvpn.net/community/releases/openvpn-${finalAttrs.version}.tar.gz";
@@ -42,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive
     lz4
     lzo
     openssl
