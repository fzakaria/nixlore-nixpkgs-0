From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvpn: fix systemd-ask-password detection
Date: Mon, 02 Nov 2026 16:02:53 +0000
Message-ID: <582293.patch.f3f03e4d6c9e@nixpkgs.nixlore.dev>
In-Reply-To: <582293@nixpkgs.nixlore.dev>
References: <582293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582293/commits/f3f03e4d6c9e58a10abee4ef76aa52875b5593c9
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
