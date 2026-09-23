From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] miniupnpd: enable systemd support
Date: Wed, 23 Sep 2026 14:48:45 +0000
Message-ID: <566225.patch.9b9ebc1966be@nixpkgs.nixlore.dev>
In-Reply-To: <566225@nixpkgs.nixlore.dev>
References: <566225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566225/commits/9b9ebc1966befea31d4f34c5aa298860ed418085
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miniupnpd/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mi/miniupnpd/package.nix b/pkgs/by-name/mi/miniupnpd/package.nix
index c0f6393be63c..c42741b23b28 100644
--- a/pkgs/by-name/mi/miniupnpd/package.nix
+++ b/pkgs/by-name/mi/miniupnpd/package.nix
@@ -8,6 +8,7 @@
   openssl,
   pkg-config,
   which,
+  systemd,
   iproute2,
   gnused,
   coreutils,
@@ -56,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [
+    systemd
     iptables-legacy
     libuuid
     openssl
@@ -79,6 +81,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--host-os-version=${linuxHeaders.version}"
     "--host-machine=${stdenv.hostPlatform.uname.processor}"
     "--firewall=${firewall}"
+    "--disable-fork"
+    "--systemd"
     # allow using various config options
     "--ipv6"
     "--igd2"
