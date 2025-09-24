From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] move-mount-beneath: unstable-2023-11-26 -> 0-unstable-2025-09-24
Date: Wed, 24 Sep 2025 12:19:25 +0000
Message-ID: <445778.patch.6bc2f8850597@nixpkgs.nixlore.dev>
In-Reply-To: <445778@nixpkgs.nixlore.dev>
References: <445778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445778/commits/6bc2f88505978ecf2968216de6d0b417a32d8f56
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 pkgs/by-name/mo/move-mount-beneath/package.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/mo/move-mount-beneath/package.nix b/pkgs/by-name/mo/move-mount-beneath/package.nix
index b60e7ec90110..844e37c2978b 100644
--- a/pkgs/by-name/mo/move-mount-beneath/package.nix
+++ b/pkgs/by-name/mo/move-mount-beneath/package.nix
@@ -2,18 +2,17 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation {
   pname = "move-mount-beneath";
-  version = "unstable-2023-11-26";
+  version = "0-unstable-2025-09-24";
 
   src = fetchFromGitHub {
     owner = "brauner";
     repo = "move-mount-beneath";
-    rev = "d3d16c0d7766eb1892fcc24a75f8d35df4b0fe45";
-    hash = "sha256-hUboFthw9ABwK6MRSNg7+iu9YbiJALNdsw9Ub3v43n4=";
+    rev = "f8773d1f99f9cfa2f5bf173e1b1d1b21eb1ee446";
+    hash = "sha256-C7QiClwFTKBcdmGilwZSCAsaVoEDXTO9384Y/47JrPk=";
   };
 
   installPhase = ''
@@ -22,15 +21,6 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  patches = [
-    # Fix uninitialized variable in flags_attr, https://github.com/brauner/move-mount-beneath/pull/2
-    (fetchpatch {
-      name = "aarch64";
-      url = "https://github.com/brauner/move-mount-beneath/commit/0bd0b863f7b98608514d90d4f2a80a21ce2e6cd3.patch";
-      hash = "sha256-D3TttAT0aFqpYC8LuVnrkLwDcfVFOSeYzUDx6VqPu1Q=";
-    })
-  ];
-
   meta = {
     description = "Toy binary to illustrate adding a mount beneath an existing mount";
     mainProgram = "move-mount";
