From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openvpn: use env. for SYSTEMD_ASK_PASSWORD
Date: Sat, 28 Nov 2026 17:06:45 +0000
Message-ID: <594638.patch.16686afb01d8@nixpkgs.nixlore.dev>
In-Reply-To: <594638@nixpkgs.nixlore.dev>
References: <594638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594638/commits/16686afb01d8b6ff8543e0ad429fb9adc9183fe3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a partial backport of 528d2cba91523a53
for better compatibility.
---
 pkgs/tools/networking/openvpn/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/openvpn/default.nix b/pkgs/tools/networking/openvpn/default.nix
index a455c79dd231..3da403a61810 100644
--- a/pkgs/tools/networking/openvpn/default.nix
+++ b/pkgs/tools/networking/openvpn/default.nix
@@ -20,13 +20,15 @@
 }:
 
 let
-  inherit (lib) optional optionals optionalString;
+  inherit (lib) optional optionals optionalString optionalAttrs;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvpn";
   version = "2.6.23";
 
-  SYSTEMD_ASK_PASSWORD = optionalString useSystemd "${systemd}/bin/systemd-ask-password";
+  env = optionalAttrs useSystemd {
+    SYSTEMD_ASK_PASSWORD = "${systemd}/bin/systemd-ask-password";
+  };
 
   src = fetchurl {
     url = "https://swupdate.openvpn.net/community/releases/openvpn-${finalAttrs.version}.tar.gz";
