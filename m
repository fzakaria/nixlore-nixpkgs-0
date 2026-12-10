From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus: add updateScript
Date: Thu, 10 Dec 2026 17:03:26 +0000
Message-ID: <600425.patch.fc8eebbe40d0@nixpkgs.nixlore.dev>
In-Reply-To: <600425@nixpkgs.nixlore.dev>
References: <600425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600425/commits/fc8eebbe40d02a87dc6862c171bcbfa33bcc2d80
X-GitHub-Login: adamcstephens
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
