From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] network-manager-sstp: modernize
Date: Mon, 07 Dec 2026 10:12:12 +0000
Message-ID: <598690.patch.a8769932c75f@nixpkgs.nixlore.dev>
In-Reply-To: <598690@nixpkgs.nixlore.dev>
References: <598690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598690/commits/a8769932c75fefd5f1b52c49af0d228cdb99f4dc
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- rec -> finalAttrs: https://github.com/NixOS/nixpkgs/issues/315337

- enable __structuredAttrs: https://github.com/NixOS/nixpkgs/issues/205690
---
 pkgs/by-name/ne/networkmanager-sstp/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ne/networkmanager-sstp/package.nix b/pkgs/by-name/ne/networkmanager-sstp/package.nix
index 81f5dfb7b1d6..494a90d9dd76 100644
--- a/pkgs/by-name/ne/networkmanager-sstp/package.nix
+++ b/pkgs/by-name/ne/networkmanager-sstp/package.nix
@@ -20,13 +20,13 @@
   withGnome ? true,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "NetworkManager-sstp";
   version = "1.3.2";
-  name = "${pname}${lib.optionalString withGnome "-gnome"}-${version}";
+  name = "${finalAttrs.pname}${lib.optionalString withGnome "-gnome"}-${finalAttrs.version}";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/${finalAttrs.pname}/${lib.versions.majorMinor finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";
     sha256 = "sha256-zd+g86cZLyibLhYLal6XzUb9wFu7kHROp0KzRM95Qng=";
   };
 
@@ -77,10 +77,11 @@ stdenv.mkDerivation rec {
   ];
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = finalAttrs.pname;
       attrPath = "networkmanager-sstp";
     };
     networkManagerPlugin = "VPN/nm-sstp-service.name";
@@ -91,4 +92,4 @@ stdenv.mkDerivation rec {
     inherit (networkmanager.meta) maintainers teams platforms;
     license = lib.licenses.gpl2Plus;
   };
-}
+})
