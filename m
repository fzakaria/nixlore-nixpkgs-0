From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] dbus: add updateScript
Date: Thu, 10 Dec 2026 17:36:58 +0000
Message-ID: <600436.patch.7900d78b410d@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/7900d78b410d8872966e6c2655444daa5cb47eeb
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbus/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/db/dbus/package.nix b/pkgs/by-name/db/dbus/package.nix
index 3365f016ed9e..ab70dd7785b9 100644
--- a/pkgs/by-name/db/dbus/package.nix
+++ b/pkgs/by-name/db/dbus/package.nix
@@ -21,6 +21,7 @@
   libx11,
   libsm,
   libice,
+  directoryListingUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -176,6 +177,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     dbus-launch = "${dbus.lib}/bin/dbus-launch";
+
+    updateScript = directoryListingUpdater {
+      odd-unstable = true;
+    };
   };
 
   meta = {
