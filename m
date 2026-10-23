From: "different-error" <tundra.louse2584@eagereverest.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nordvpn: 5.4.1 -> 6.0.1
Date: Fri, 23 Oct 2026 05:41:52 +0000
Message-ID: <577673.patch.8716ce3ee9fb@nixpkgs.nixlore.dev>
In-Reply-To: <577673@nixpkgs.nixlore.dev>
References: <577673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577673/commits/8716ce3ee9fb70a154d31e296acbf2b269e4540a
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update to version 6.0.1
- remove openvpn XOR obfuscation (upstream switched to NordWhisper)

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/no/nordvpn/cli.nix     | 36 ++++-------------------------
 pkgs/by-name/no/nordvpn/package.nix |  4 ++--
 2 files changed, 6 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/no/nordvpn/cli.nix b/pkgs/by-name/no/nordvpn/cli.nix
index d389e283e6bf..df9c85e17188 100644
--- a/pkgs/by-name/no/nordvpn/cli.nix
+++ b/pkgs/by-name/no/nordvpn/cli.nix
@@ -7,7 +7,6 @@
   buildGoModule,
   copyDesktopItems,
   e2fsprogs,
-  fetchFromGitHub,
   iproute2,
   lib,
   libxslt,
@@ -19,33 +18,6 @@
   systemdMinimal,
   wireguard-tools,
 }:
-let
-  patchedOpenvpn = openvpn.overrideAttrs (old: {
-    # Apply XOR obfuscation patches to disguise OpenVPN traffic,
-    # enabling connectivity on networks that block VPN protocols via DPI.
-    patches =
-      let
-        tunnelblickSrc = fetchFromGitHub {
-          owner = "Tunnelblick";
-          repo = "Tunnelblick";
-          # https://github.com/NordSecurity/nordvpn-linux/blob/4.6.0/ci/openvpn/env.sh#L11
-          tag = "v6.0beta09";
-          hash = "sha256-uLYrBgwX3HkEV06snlIYLsgfhD5lNDVR21D56ygoStY=";
-        };
-
-        pathDir = "third_party/sources/openvpn/openvpn-2.6.12/patches";
-      in
-      (old.patches or [ ])
-      ++ (map (fname: "${tunnelblickSrc}/${pathDir}/${fname}") [
-        "02-tunnelblick-openvpn_xorpatch-a.diff"
-        "03-tunnelblick-openvpn_xorpatch-b.diff"
-        "04-tunnelblick-openvpn_xorpatch-c.diff"
-        "05-tunnelblick-openvpn_xorpatch-d.diff"
-        "06-tunnelblick-openvpn_xorpatch-e.diff"
-      ]);
-  });
-
-in
 buildGoModule (finalAttrs: {
   inherit src version;
 
@@ -56,7 +28,7 @@ buildGoModule (finalAttrs: {
     makeWrapper
   ];
 
-  vendorHash = "sha256-vqNxPGcxGiEtBOGr+ZJHJNts/N4RMQzAL9DOjk13v/w=";
+  vendorHash = "sha256-dqKpsik9/wlWiJLJaB5bo6cBhkJFT1n6KDfsHq4YGx0=";
 
   preBuild = ''
     # redirect AppDataPathStatic (/usr/lib/nordvpn) to $out/bin so that
@@ -64,9 +36,9 @@ buildGoModule (finalAttrs: {
     substituteInPlace internal/constants.go \
         --replace-fail "/usr/lib/nordvpn" "$out/bin"
 
-    # hardcode the openvpn path to the patched one
+    # hardcode the openvpn path
     old_ovpn_path='filepath.Join(internal.AppDataPathStatic, "openvpn")'
-    new_ovpn_path='"${patchedOpenvpn}/bin/openvpn"'
+    new_ovpn_path='"${openvpn}/bin/openvpn"'
     substituteInPlace daemon/vpn/openvpn/config.go \
         --replace-fail "$old_ovpn_path" "$new_ovpn_path"
   '';
@@ -137,7 +109,7 @@ buildGoModule (finalAttrs: {
         iproute2
         libxslt # xsltproc: used to populate OpenVPN configuration files from templates
         nftables
-        patchedOpenvpn
+        openvpn
         procps
         systemdMinimal
         wireguard-tools
diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
index 9e350887393d..15e6445cafd9 100644
--- a/pkgs/by-name/no/nordvpn/package.nix
+++ b/pkgs/by-name/no/nordvpn/package.nix
@@ -7,7 +7,7 @@
   _experimental-update-script-combinators,
 }:
 let
-  version = "5.4.1";
+  version = "6.0.1";
 
   common = {
     inherit version;
@@ -16,7 +16,7 @@ let
       owner = "NordSecurity";
       repo = "nordvpn-linux";
       tag = version;
-      hash = "sha256-sgitiRSkqS+mWA/qqQxA810pTg8LQl+RhB2go0/HBkg=";
+      hash = "sha256-FI65+ZrsTYAXYoK5HYFWjyGXZZaajC+HCtROtZno5CM=";
     };
 
     # rec so that changelog can reference homepage
