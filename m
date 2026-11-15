From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victorialogs: 1.52.1 -> 1.54.0
Date: Sun, 15 Nov 2026 11:58:47 +0000
Message-ID: <588567.patch.27b2f034afc5@nixpkgs.nixlore.dev>
In-Reply-To: <588567@nixpkgs.nixlore.dev>
References: <588567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588567/commits/27b2f034afc5fc4efc1ba82f058f8a4777fbd64f
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the LTS line is only available for VictoriaLogs Enterprise and
the GitHub releases are just created on the 1.52.0 base tag.

Changelog: https://github.com/VictoriaMetrics/VictoriaLogs/releases/tag/v1.53.0
Changelog: https://github.com/VictoriaMetrics/VictoriaLogs/releases/tag/v1.54.0
---
 pkgs/by-name/vi/victorialogs/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vi/victorialogs/package.nix b/pkgs/by-name/vi/victorialogs/package.nix
index 15a2095cc8a3..d03403156f09 100644
--- a/pkgs/by-name/vi/victorialogs/package.nix
+++ b/pkgs/by-name/vi/victorialogs/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   nix-update-script,
   nixosTests,
@@ -8,15 +8,15 @@
   withVlAgent ? false,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "VictoriaLogs";
-  version = "1.52.1";
+  version = "1.54.0";
 
   src = fetchFromGitHub {
     owner = "VictoriaMetrics";
     repo = "VictoriaLogs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V4TWpv72LJ0FUYruwXvhmCpOLQh5l+7Of7aJS8vF6J0=";
+    hash = "sha256-GyMbmWKBYdTSKdjvTLVI+YbPu/aFcwS1sMFZQ5p3Mec=";
   };
 
   vendorHash = null;
@@ -49,7 +49,7 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     tests = lib.recurseIntoAttrs nixosTests.victorialogs;
-    updateScript = nix-update-script { extraArgs = [ "--version-regex=v(1\\.52\\.[0-9]+)" ]; };
+    updateScript = nix-update-script { };
   };
 
   meta = {
