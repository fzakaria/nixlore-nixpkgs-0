From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Mon, 12 Jan 2026 17:03:40 +0000
Message-ID: <478575.c3739565853@nixpkgs.nixlore.dev>
In-Reply-To: <478575@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#issuecomment-3739565853
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing locally, I was able to avoid rebuilds for `jetbrains.idea` with the following patch:

```diff
diff --git a/pkgs/applications/editors/jetbrains/builder/default.nix b/pkgs/applications/editors/jetbrains/builder/default.nix
index c0bf69d462c2..b710bb9cc0d9 100644
--- a/pkgs/applications/editors/jetbrains/builder/default.nix
+++ b/pkgs/applications/editors/jetbrains/builder/default.nix
@@ -23,6 +23,7 @@ lib.extendMkDerivation {
     excludeDrvArgNames = [
       "product"
       "productShort"
+      "buildNumber"
       "wmClass"
       "libdbm"
       "fsnotifier"
diff --git a/pkgs/applications/editors/jetbrains/builder/linux.nix b/pkgs/applications/editors/jetbrains/builder/linux.nix
index 76a08a4220a9..5194df00de23 100644
--- a/pkgs/applications/editors/jetbrains/builder/linux.nix
+++ b/pkgs/applications/editors/jetbrains/builder/linux.nix
@@ -81,21 +81,19 @@ lib.extendMkDerivation {
     {
       inherit desktopItem vmoptsIDE vmoptsFile;
 
-      buildInputs = [
+      buildInputs = buildInputs ++ [
         stdenv.cc.cc
         fontconfig
         libGL
         libX11
-      ]
-      ++ buildInputs;
+      ];
 
-      nativeBuildInputs = [
+      nativeBuildInputs = nativeBuildInputs ++ [
         makeWrapper
         patchelf
         unzip
         autoPatchelfHook
-      ]
-      ++ nativeBuildInputs;
+      ];
 
       postPatch = ''
         rm -rf jbr
```

1. buildInputs order was accidentally changed (not important, but does technically change the drv)
2. `buildNumber` was accidentally added as a derivation attr

Maybe this is enough for all IDEs?

I'm not suggesting that avoiding all rebuilds should be the end goal, but it does make the _initial_ switch easier to review 🙂 

To fully take advantage of fixpoint-args args, making them more accessible from `finalAttrs` and overridable via `overrideAttrs`, we'll want to allow more args to propagate into derivationAttrs (rather than being excluded). But it probably makes sense to do this after verifying that the initial change is rebuild-free.
