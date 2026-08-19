From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modemmanager: replace systemd dependency with systemdLibs
Date: Wed, 19 Aug 2026 20:33:54 +0000
Message-ID: <554460.patch.58d084bdd271@nixpkgs.nixlore.dev>
In-Reply-To: <554460@nixpkgs.nixlore.dev>
References: <554460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554460/commits/58d084bdd271bf4020f3471ebd67374cd5bab331
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/modemmanager/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/modemmanager/package.nix b/pkgs/by-name/mo/modemmanager/package.nix
index a7a73ee2c50f..a0bfff3f6468 100644
--- a/pkgs/by-name/mo/modemmanager/package.nix
+++ b/pkgs/by-name/mo/modemmanager/package.nix
@@ -26,8 +26,8 @@
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
   polkit,
   withPolkit ? lib.meta.availableOn stdenv.hostPlatform polkit,
-  systemd,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemdLibs,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
 }:
 
 stdenv.mkDerivation rec {
@@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
     polkit
   ]
   ++ lib.optionals withSystemd [
-    systemd
+    systemdLibs
   ];
 
   nativeInstallCheckInputs = [
