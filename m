From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] shadps4: 0.17.0 -> 0.18.0
Date: Mon, 17 Aug 2026 05:12:29 +0000
Message-ID: <553525.patch.de4a1faad461@nixpkgs.nixlore.dev>
In-Reply-To: <553525@nixpkgs.nixlore.dev>
References: <553525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553525/commits/de4a1faad4616d7cee427a1087c1b6a13a41e73a
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shadps4-emu/shadPS4/releases/tag/v.0.18.0
Diff: https://github.com/shadps4-emu/shadPS4/compare/v.0.17.0...v.0.18.0

(cherry picked from commit 0e2608415ad6e08230947c51ac29d550e0e59c72)
---
 pkgs/by-name/sh/shadps4/package.nix | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index 4111f4b3ca71..b6b941b65faa 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -2,8 +2,7 @@
   lib,
   clangStdenv,
   fetchFromGitHub,
-  fetchpatch2,
-  makeWrapper,
+  makeBinaryWrapper,
 
   nixosTests,
   alsa-lib,
@@ -71,13 +70,13 @@ let
 in
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "shadps4";
-  version = "0.17.0";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadPS4";
     tag = "v.${finalAttrs.version}";
-    hash = "sha256-Z3UwxK+0D3RXKTM0ybYG4U42bInjF05KlMXzxN4UcNg=";
+    hash = "sha256-n2q4qmbknkT6kb6I5aeu6tU6EzSIfdrV+ptzQvhUJ/Q=";
 
     postCheckout = ''
       git -C "$out" rev-parse --short=8 HEAD > $out/COMMIT
@@ -105,15 +104,6 @@ clangStdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
-  patches = [
-    # https://github.com/shadps4-emu/shadPS4/pull/4786
-    (fetchpatch2 {
-      name = "use-system-zarchive.patch";
-      url = "https://github.com/shadps4-emu/shadPS4/commit/71c48b43570ac8df545d3d96261b0ec7fa37c808.patch?full_index=1";
-      hash = "sha256-MQiw+DGi/85nTSAVrNw2GmwhbBD7/Xy3lCIDMg1HxxU=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace src/common/scm_rev.cpp.in \
       --replace-fail @APP_VERSION@ ${finalAttrs.version} \
@@ -129,7 +119,7 @@ clangStdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
-    makeWrapper
+    makeBinaryWrapper
   ];
 
   buildInputs = [
