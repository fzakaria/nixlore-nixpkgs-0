From: "curoky" <cccuroky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dive: remove obsolete libpod dependencies
Date: Sat, 03 Oct 2026 02:24:25 +0000
Message-ID: <569646.patch.e75ec6801406@nixpkgs.nixlore.dev>
In-Reply-To: <569646@nixpkgs.nixlore.dev>
References: <569646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569646/commits/e75ec680140624e44fec876885aba1e5716ce2bb
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dive stopped embedding libpod in 0.9.1 and now invokes the Podman
executable. The Nix expression still retained the build inputs added
for libpod in 0.9.0.

Remove the unused pkg-config, btrfs-progs, GPGME, and LVM2 inputs.

Assisted-by: TraeCode (GPT-5)
---
 pkgs/by-name/di/dive/package.nix | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/pkgs/by-name/di/dive/package.nix b/pkgs/by-name/di/dive/package.nix
index 2cb1cee3e995..9819113ab2c6 100644
--- a/pkgs/by-name/di/dive/package.nix
+++ b/pkgs/by-name/di/dive/package.nix
@@ -3,11 +3,7 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
-  pkg-config,
   installShellFiles,
-  btrfs-progs,
-  gpgme,
-  lvm2,
 }:
 buildGoModule (finalAttrs: {
   pname = "dive";
@@ -22,16 +18,7 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-egsFnnHZMPRTJeFw6uByE9OJH06zqKRTvQi9XhegbDI=";
 
-  nativeBuildInputs = [
-    pkg-config
-    installShellFiles
-  ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    btrfs-progs
-    gpgme
-    lvm2
-  ];
+  nativeBuildInputs = [ installShellFiles ];
 
   ldflags = [
     "-s"
