From: "lenny" <me@lenny.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] domoticz: 2026.2-unstable-2026-07-09 -> 2026.3
Date: Mon, 03 Aug 2026 21:03:19 +0000
Message-ID: <548931.patch.b4c4b65a75e6@nixpkgs.nixlore.dev>
In-Reply-To: <548931@nixpkgs.nixlore.dev>
References: <548931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548931/commits/b4c4b65a75e60a2911d49a66349b25189b623d5e
X-GitHub-Login: LennyPenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/domoticz/domoticz/blob/2026.3/History.txt
---
 pkgs/by-name/do/domoticz/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/do/domoticz/package.nix b/pkgs/by-name/do/domoticz/package.nix
index 5bbdf8dc17cd..c78e170c21ec 100644
--- a/pkgs/by-name/do/domoticz/package.nix
+++ b/pkgs/by-name/do/domoticz/package.nix
@@ -19,17 +19,18 @@
   cereal,
   minizip,
   versionCheckHook,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "domoticz";
-  version = "2026.2-unstable-2026-07-09";
+  version = "2026.3";
 
   src = fetchFromGitHub {
     owner = "domoticz";
     repo = "domoticz";
-    rev = "7e12d1e5d7bf3f7d083ef31d5dd611d678f89d48"; # pinned due to removed dependency (see nixpkgs pr #539060)
-    hash = "sha256-+6EIEsgGTaLEPzBa/R5EYAxnYB3+cj54LGDJwutTQGA=";
+    tag = finalAttrs.version;
+    hash = "sha256-ATz5SZLGOX7+sLiX2dV43gJfVcSN0PUIwtQWPxBJDXY=";
     fetchSubmodules = true;
   };
 
@@ -79,10 +80,12 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeInstallCheckInputs = [
-    # versionCheckHook # readd once we can move to a tagged release again
+    versionCheckHook
   ];
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Home automation system";
     longDescription = ''
