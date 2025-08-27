From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] mdns-scanner: add passthru.updateScript
Date: Wed, 27 Aug 2025 08:49:33 +0000
Message-ID: <437452.patch.b813ac92cabe@nixpkgs.nixlore.dev>
In-Reply-To: <437452@nixpkgs.nixlore.dev>
References: <437452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437452/commits/b813ac92cabefb6b19d2cf06a59b3c4cb5cb5f32
X-GitHub-Login: darkprof83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ba84957b9ffff6c75ebfeaafcfc2ecffde42d742)
---
 pkgs/by-name/md/mdns-scanner/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/md/mdns-scanner/package.nix b/pkgs/by-name/md/mdns-scanner/package.nix
index e85fed6926aa..c52648411cb3 100644
--- a/pkgs/by-name/md/mdns-scanner/package.nix
+++ b/pkgs/by-name/md/mdns-scanner/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -17,6 +18,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-n/KVarvd3gcWLYZD5Ww7XoMRHRuTcldxI/HB4Wta5NA=";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/CramBL/mdns-scanner";
     description = "Scan a network and create a list of IPs and associated hostnames, including mDNS hostnames and other aliases";
