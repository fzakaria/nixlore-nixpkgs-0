From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libusb1: enable structuredAttrs, use tag/hash
Date: Sun, 08 Nov 2026 13:53:25 +0000
Message-ID: <584953.patch.172b3fc9aa84@nixpkgs.nixlore.dev>
In-Reply-To: <584953@nixpkgs.nixlore.dev>
References: <584953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584953/commits/172b3fc9aa8422d26a06cd1166e86295852ff2c4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libusb1/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libusb1/package.nix b/pkgs/by-name/li/libusb1/package.nix
index 2e2c99861478..985ea9c9af11 100644
--- a/pkgs/by-name/li/libusb1/package.nix
+++ b/pkgs/by-name/li/libusb1/package.nix
@@ -21,8 +21,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "libusb";
     repo = "libusb";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-qgs8h1vSqJg2muBDWN5nJlvaMjGYZnwMg1m07rqzHco=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qgs8h1vSqJg2muBDWN5nJlvaMjGYZnwMg1m07rqzHco=";
   };
 
   outputs = [
@@ -68,6 +68,8 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $out/examples/bin/fxload $out/sbin/fxload
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://libusb.info/";
     description = "Cross-platform user-mode USB device library";
