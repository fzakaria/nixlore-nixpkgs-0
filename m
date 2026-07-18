From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] stardust-xr-gravity: 0-unstable-2024-12-29 -> 0.51.1
Date: Sat, 18 Jul 2026 08:41:42 +0000
Message-ID: <543162.patch.fccaf1962077@nixpkgs.nixlore.dev>
In-Reply-To: <543162@nixpkgs.nixlore.dev>
References: <543162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543162/commits/fccaf196207758d62186a00a57484d9ad63e5dae
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 59f18434185e060b7a763370c2c4247ecb7443e2)
---
 pkgs/by-name/st/stardust-xr-gravity/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-gravity/package.nix b/pkgs/by-name/st/stardust-xr-gravity/package.nix
index d0dc92a150ab..622fdd716393 100644
--- a/pkgs/by-name/st/stardust-xr-gravity/package.nix
+++ b/pkgs/by-name/st/stardust-xr-gravity/package.nix
@@ -5,14 +5,14 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stardust-xr-gravity";
-  version = "0-unstable-2024-12-29";
+  version = "0.51.1";
 
   src = fetchFromGitHub {
     owner = "stardustxr";
     repo = "gravity";
-    rev = "eca5e835cd3abee69984ce6312610644801457a9";
+    tag = finalAttrs.version;
     hash = "sha256-upw0MjGccSI1B10wabKPMGrEo7ATfg4a7Hzaucbf99w=";
   };
 
@@ -31,4 +31,4 @@ rustPlatform.buildRustPackage {
     teams = with lib.teams; [ stardust-xr ];
     platforms = lib.platforms.unix;
   };
-}
+})
