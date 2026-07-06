From: "lenny" <me@lenny.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] domoticz: 2024.7 -> 2026.2
Date: Mon, 06 Jul 2026 19:56:05 +0000
Message-ID: <539060.patch.2749226cd3d7@nixpkgs.nixlore.dev>
In-Reply-To: <539060@nixpkgs.nixlore.dev>
References: <539060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539060/commits/2749226cd3d799334d7fd8f03a791c4d6f890301
X-GitHub-Login: LennyPenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/domoticz/domoticz/blob/2026.2/History.txt
---
 pkgs/by-name/do/domoticz/package.nix | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/do/domoticz/package.nix b/pkgs/by-name/do/domoticz/package.nix
index beeeafccb3a0..54656440834f 100644
--- a/pkgs/by-name/do/domoticz/package.nix
+++ b/pkgs/by-name/do/domoticz/package.nix
@@ -20,27 +20,21 @@
   cereal,
   minizip,
   versionCheckHook,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "domoticz";
-  version = "2024.7";
+  version = "2026.2";
 
   src = fetchFromGitHub {
     owner = "domoticz";
     repo = "domoticz";
     tag = finalAttrs.version;
-    hash = "sha256-D8U1kK3m1zT83YvZ42hGSU9PzBfS1VGr2mxUYbM2vNQ=";
+    hash = "sha256-WJDNnzjmQe9Ap5EqmXEgrglIbGcLRRFBJgAHDvzswzo=";
+    fetchSubmodules = true;
   };
 
-  patches = [
-    # Boost 1.87 compatibility, remove once upgraded to 2025.1
-    (fetchpatch {
-      url = "https://github.com/domoticz/domoticz/commit/5d0db89bbd120ed5dc05b4ff8c136f14a42f0cd3.patch";
-      hash = "sha256-FPe83yJKJEgnY3kABy9CTRe1CBh42dPG1ZWCUE5PO8E=";
-    })
-  ];
-
   buildInputs = [
     openssl
     python3
@@ -91,6 +85,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Home automation system";
     longDescription = ''
@@ -105,8 +101,5 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     broken = stdenv.hostPlatform.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/staging-next/domoticz.x86_64-darwin
     mainProgram = "domoticz";
-    knownVulnerabilities = [
-      "CVE-2026-1001"
-    ];
   };
 })
