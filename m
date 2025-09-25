From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] networkmanager: 1.52.1 -> 1.54.1
Date: Thu, 25 Sep 2025 18:49:11 +0000
Message-ID: <446121.patch.d2dd179f5380@nixpkgs.nixlore.dev>
In-Reply-To: <446121@nixpkgs.nixlore.dev>
References: <446121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446121/commits/d2dd179f538015bf3c310c213144d50f530a0f7f
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add conditional NBFT (NVMe Boot Firmware Table) support via withNbft option
- Enable NBFT by default when libnvme is available
- Add libnvme to buildInputs when NBFT is enabled
- Update hash for new version
- Fixes build failure where NBFT support is required by default in 1.54.1
---
 pkgs/tools/networking/networkmanager/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
index dd1d931001a2..7a6d6d34a544 100644
--- a/pkgs/tools/networking/networkmanager/default.nix
+++ b/pkgs/tools/networking/networkmanager/default.nix
@@ -52,7 +52,10 @@
   systemd,
   udev,
   udevCheckHook,
+  libnvme,
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  # NBFT (NVMe Boot Firmware Table) support
+  withNbft ? libnvme != null,
 }:
 
 let
@@ -60,11 +63,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "networkmanager";
-  version = "1.52.1";
+  version = "1.54.1";
 
   src = fetchurl {
     url = "https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/releases/${finalAttrs.version}/downloads/NetworkManager-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ixIsc0k6cvK65SfBJc69h3EWcbkDUtvisXiKupV1rG8=";
+    hash = "sha256-APPwvhKsTUhY6/FSQwuS3vFXSAP/YQf378dkoFbUxMc=";
   };
 
   outputs = [
@@ -107,6 +110,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dnmtui=true"
     "-Ddnsmasq=${dnsmasq}/bin/dnsmasq"
     "-Dqt=false"
+    # NBFT (NVMe Boot Firmware Table) support
+    (lib.mesonBool "nbft" withNbft)
 
     # Handlers
     "-Dresolvconf=${openresolv}/bin/resolvconf"
@@ -158,6 +163,9 @@ stdenv.mkDerivation (finalAttrs: {
     newt
     jansson
     dbus # used to get directory paths with pkg-config during configuration
+  ]
+  ++ lib.optionals withNbft [
+    libnvme
   ];
 
   propagatedBuildInputs = [
