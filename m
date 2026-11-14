From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dbus: systemdMinimal -> systemdLibs
Date: Sat, 14 Nov 2026 18:16:19 +0000
Message-ID: <588294.patch.e7ff91558555@nixpkgs.nixlore.dev>
In-Reply-To: <588294@nixpkgs.nixlore.dev>
References: <588294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588294/commits/e7ff91558555edabe0541f9918cfcac825732862
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbus/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/db/dbus/package.nix b/pkgs/by-name/db/dbus/package.nix
index 3365f016ed9e..7e2e85971699 100644
--- a/pkgs/by-name/db/dbus/package.nix
+++ b/pkgs/by-name/db/dbus/package.nix
@@ -4,8 +4,8 @@
   fetchurl,
   pkg-config,
   expat,
-  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
-  systemdMinimal,
+  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  systemdLibs,
   audit,
   libcap_ng,
   libapparmor,
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     libice
     libsm
   ]
-  ++ lib.optional enableSystemd systemdMinimal
+  ++ lib.optional enableSystemd systemdLibs
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     audit
     libapparmor
@@ -142,7 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals enableSystemd [
     "--cross-file=${writeText "crossfile.ini" ''
       [binaries]
-      systemctl = '${systemdMinimal}/bin/systemctl'
+      systemctl = '/run/current-system/sw/bin/systemctl'
     ''}"
   ];
 
