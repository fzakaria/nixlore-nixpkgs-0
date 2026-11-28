From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openvpn: fix systemd-ask-password detection
Date: Sat, 28 Nov 2026 17:06:44 +0000
Message-ID: <594638.patch.51c05c12aa91@nixpkgs.nixlore.dev>
In-Reply-To: <594638@nixpkgs.nixlore.dev>
References: <594638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594638/commits/51c05c12aa91d1e568771220eb1879e58b8c5a00
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f3f03e4d6c9e58a10abee4ef76aa52875b5593c9)
---
 pkgs/tools/networking/openvpn/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/networking/openvpn/default.nix b/pkgs/tools/networking/openvpn/default.nix
index f188f79be11f..a455c79dd231 100644
--- a/pkgs/tools/networking/openvpn/default.nix
+++ b/pkgs/tools/networking/openvpn/default.nix
@@ -10,6 +10,7 @@
   openssl,
   pam,
   useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  systemd,
   systemdLibs,
   update-systemd-resolved,
   pkcs11Support ? false,
@@ -25,6 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "openvpn";
   version = "2.6.23";
 
+  SYSTEMD_ASK_PASSWORD = optionalString useSystemd "${systemd}/bin/systemd-ask-password";
+
   src = fetchurl {
     url = "https://swupdate.openvpn.net/community/releases/openvpn-${finalAttrs.version}.tar.gz";
     hash = "sha256-QEHHCRYr7BMlq/WqjPJ6JVzEd8Y0sV7jEEEccB/ECpY=";
