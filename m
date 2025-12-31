From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10: 10.26.1 -> 10.28.0
Date: Wed, 31 Dec 2025 12:00:33 +0000
Message-ID: <473587.c3702071703@nixpkgs.nixlore.dev>
In-Reply-To: <473587@nixpkgs.nixlore.dev>
References: <473587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473587#issuecomment-3702071703
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to fix `voicevox` with the diff below, but now I am getting a completely new error :O

The new error for `/nix/store/j69aw68cljrkd0r5dcrqd0d4f4a41cbr-voicevox-pnpm-deps.drv`:
```
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
ERROR: noBrokenSymlinks: the symlink /nix/store/3pyq9yill079zgp6cga9x09d2cr2k05z-voicevox-pnpm-deps/v10/projects/9e3e8324197792441e48a181164bd998 points to /build directory: /build/source
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
```
Is this a new pnpm feature?

```diff
diff --git a/pkgs/by-name/vo/voicevox/package.nix b/pkgs/by-name/vo/voicevox/package.nix
index fc4276264487..8e8e2c68b617 100644
--- a/pkgs/by-name/vo/voicevox/package.nix
+++ b/pkgs/by-name/vo/voicevox/package.nix
@@ -10,7 +10,8 @@
   jq,
   makeWrapper,
   moreutils,
-  nodejs,
+  nodejs_22,
+  buildPackages,
   fetchPnpmDeps,
   pnpmConfigHook,
   pnpm,
@@ -19,7 +20,9 @@
   electron,
   voicevox-engine,
 }:
-
+let
+  pnpm' = pnpm.override { nodejs = buildPackages.nodejs_22; };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "voicevox";
   version = "0.25.0";
@@ -53,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
       patches
       postPatch
       ;
+    pnpm = pnpm';
 
     # let's just be safe and add these explicitly to nativeBuildInputs
     # even though the fetcher already uses them in its implementation
@@ -70,9 +74,9 @@ stdenv.mkDerivation (finalAttrs: {
     jq
     makeWrapper
     moreutils
-    nodejs
+    nodejs_22
     pnpmConfigHook
-    pnpm
+    pnpm'
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     copyDesktopItems

```
