From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] Revert "nixos/systemd: patch to avoid failure during systemd reexec"
Date: Tue, 29 Sep 2026 13:30:28 +0000
Message-ID: <568258.patch.34dffea30c3e@nixpkgs.nixlore.dev>
In-Reply-To: <568258@nixpkgs.nixlore.dev>
References: <568258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568258/commits/34dffea30c3ed98525cf0a9d06972ed1821d7047
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4ecabf5d48e80d2abe3847353b4471ee6cf2aea7.
It shouldn't be needed (and should conflict) after f278f3ff193.
---
 nixos/modules/system/boot/systemd.nix | 16 +---------------
 1 file changed, 1 insertion(+), 15 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 85693da630c6..f48256a599a5 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -244,21 +244,7 @@ in
 
   options.systemd = {
 
-    package = mkPackageOption pkgs "systemd" { } // {
-      apply =
-        pkg:
-        pkg.overrideAttrs (prevAttrs: {
-          patches = prevAttrs.patches or [ ] ++ [
-            # Remove this with v261.5; it fixes an issue with switch-to-configuration
-            # https://github.com/NixOS/nixpkgs/pull/558350#issuecomment-5740583354
-            (pkgs.fetchpatch {
-              name = "postpone-d-bus-queue-dispatch.patch";
-              url = "https://github.com/systemd/systemd/commit/266b3e50218e2b27cd67d2371c165bf53ad3bf00.patch";
-              hash = "sha256-dEEzZUqicnmgDuXVBV1y0BxzgKbb6Q47Dmxj+O71bFE=";
-            })
-          ];
-        });
-    };
+    package = mkPackageOption pkgs "systemd" { };
 
     enableStrictShellChecks = mkEnableOption "" // {
       description = ''
