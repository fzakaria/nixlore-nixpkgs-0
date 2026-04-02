From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] elogind: fixup hardcoded references to /sbin
Date: Thu, 02 Apr 2026 20:56:21 +0000
Message-ID: <506122.patch.57cbe42cc2e9@nixpkgs.nixlore.dev>
In-Reply-To: <506122@nixpkgs.nixlore.dev>
References: <506122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506122/commits/57cbe42cc2e91853217408168607ac14b16792f2
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elogind/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/el/elogind/package.nix b/pkgs/by-name/el/elogind/package.nix
index b08378bb96a1..c04853ffc773 100644
--- a/pkgs/by-name/el/elogind/package.nix
+++ b/pkgs/by-name/el/elogind/package.nix
@@ -35,6 +35,9 @@
   enableSystemd ? false,
 }:
 
+let
+  system = "/run/current-system/sw";
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "elogind";
   version = "255.5";
@@ -148,6 +151,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "dbuspolicydir" "${placeholder "out"}/share/dbus-1/system.d")
     (lib.mesonOption "dbussystemservicedir" "${placeholder "out"}/share/dbus-1/system-services")
     (lib.mesonOption "sysconfdir" "${placeholder "out"}/etc")
+    (lib.mesonOption "halt-path" "${system}/bin/halt")
+    (lib.mesonOption "poweroff-path" "${system}/bin/poweroff")
+    (lib.mesonOption "reboot-path" "${system}/bin/reboot")
     (lib.mesonBool "utmp" (!stdenv.hostPlatform.isMusl))
     (lib.mesonEnable "xenctrl" false)
   ];
