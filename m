From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus: add passthru.tests
Date: Sat, 14 Nov 2026 13:19:02 +0000
Message-ID: <588171.patch.300000456234@nixpkgs.nixlore.dev>
In-Reply-To: <588171@nixpkgs.nixlore.dev>
References: <588171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588171/commits/3000004562344b0b4a96e57f2ab3d96319557f33
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbus/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/db/dbus/package.nix b/pkgs/by-name/db/dbus/package.nix
index 2e1f36b7831e..b243dc79b629 100644
--- a/pkgs/by-name/db/dbus/package.nix
+++ b/pkgs/by-name/db/dbus/package.nix
@@ -21,6 +21,12 @@
   libx11,
   libsm,
   libice,
+
+  # for passthru.tests
+  cups,
+  libsecret,
+  tinysparql,
+  python3Packages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -176,6 +182,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     dbus-launch = "${dbus.lib}/bin/dbus-launch";
+
+    tests = {
+      inherit cups libsecret tinysparql;
+      inherit (python3Packages) dbus-fast jeepney;
+    };
   };
 
   meta = {
