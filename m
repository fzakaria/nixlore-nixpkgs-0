From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keybase{,-gui}: 6.5.1 -> 6.6.3
Date: Sun, 08 Mar 2026 00:39:48 +0000
Message-ID: <497751.patch.36e02c195b9b@nixpkgs.nixlore.dev>
In-Reply-To: <497751@nixpkgs.nixlore.dev>
References: <497751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497751/commits/36e02c195b9b55bbd5ccc3b98b13f10ac4ce0dbd
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keybase-gui/package.nix | 11 ++++-------
 pkgs/by-name/ke/keybase/package.nix     |  6 +++---
 2 files changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ke/keybase-gui/package.nix b/pkgs/by-name/ke/keybase-gui/package.nix
index 37f9754616a2..9a4162a07d22 100644
--- a/pkgs/by-name/ke/keybase-gui/package.nix
+++ b/pkgs/by-name/ke/keybase-gui/package.nix
@@ -41,18 +41,18 @@
 }:
 
 let
-  versionSuffix = "20250428154451.19f9cfeddb";
+  versionSuffix = "20260603142455.f60f2ff97e";
 in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keybase-gui";
-  version = "6.5.1"; # Find latest version and versionSuffix from https://prerelease.keybase.io/deb/dists/stable/main/binary-amd64/Packages
+  version = "6.6.3"; # Find latest version and versionSuffix from https://prerelease.keybase.io/deb/dists/stable/main/binary-amd64/Packages
 
   src = fetchurl {
     url = "https://s3.amazonaws.com/prerelease.keybase.io/linux_binaries/deb/keybase_${
       finalAttrs.version + "-" + versionSuffix
     }_amd64.deb";
-    hash = "sha256-PCKi1lavGwLbCoMTMG4h6PJTIzwRAu542eYqDDKzU4Y=";
+    hash = "sha256-4OqjEc2kLJpJ7FC7WR0DAfsmsrvoKHrm4RtBdGpkti4=";
   };
 
   strictDeps = true;
@@ -145,7 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
     chmod +x $out/bin/keybase-gui
 
     substituteInPlace $out/share/applications/keybase.desktop \
-      --replace run_keybase $out/bin/keybase-gui
+      --replace-fail run_keybase $out/bin/keybase-gui
   '';
 
   meta = {
@@ -163,8 +163,5 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.bsd3;
-    knownVulnerabilities = [
-      "Uses Electron 28, EOL on 05 Dec 2023. Has many known CVEs"
-    ];
   };
 })
diff --git a/pkgs/by-name/ke/keybase/package.nix b/pkgs/by-name/ke/keybase/package.nix
index f27e92ace0b4..5c7e00a9775b 100644
--- a/pkgs/by-name/ke/keybase/package.nix
+++ b/pkgs/by-name/ke/keybase/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "keybase";
-  version = "6.5.1";
+  version = "6.6.3";
 
   modRoot = "go";
   subPackages = [
@@ -22,9 +22,9 @@ buildGoModule (finalAttrs: {
     owner = "keybase";
     repo = "client";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-B3vedsxQM4FDZVpkMKR67DF7FtaTPhGIJ1e2lViKYzg=";
+    hash = "sha256-TRDJINzuObgn6JWZ9CoHWxKO23I9sceDlB4MmnqlOvw=";
   };
-  vendorHash = "sha256-uw1tiaYoMpMXCYt5bPL5OBbK09PJmAQYQDrDwuPShxU=";
+  vendorHash = "sha256-OGavtp0vYqK0D4P+ypVyEF8GsvDvfIDQXsjlKmpKJJ4=";
 
   strictDeps = true;
   structuredAttrs = true;
