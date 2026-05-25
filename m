From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice-desktopeditors: 9.1.0 -> 9.4.0
Date: Mon, 25 May 2026 20:33:03 +0000
Message-ID: <498961.c4537061498@nixpkgs.nixlore.dev>
In-Reply-To: <498961@nixpkgs.nixlore.dev>
References: <498961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498961#issuecomment-4537061498
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Greetings @ddogfoodd, @nh2, and @GTrunSec.

While you've got this PR open, if you don't mind, I'd like to add support for adding extra fonts and (while I'm at it) add libGL to get rid of some ldopen errors. Also, a fix is needed for the noto font which currently isn't accessible to onlyoffice. Here's the gist of it: 

```
diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index 482374cbdd0d..14b6aed28445 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -3,6 +3,9 @@
   lib,
   fetchurl,
   buildFHSEnv,
+  symlinkJoin,
+  runCommand,
+  extraFontPackages ? [ ],
   # Alphabetic ordering below
   alsa-lib,
   at-spi2-atk,
@@ -28,6 +31,7 @@
   libdrm,
   makeWrapper,
   libgbm,
+  libGL,
   noto-fonts-cjk-sans,
   nspr,
   nss,
@@ -68,6 +72,19 @@ let
   # TODO: Find out which of these fonts we'd be allowed to distribute along
   #       with this package, or how to make this easier for users otherwise.
 
+  onlyoffice-fonts = symlinkJoin {
+    name = "onlyoffice-fonts";
+    paths = [ noto-fonts-cjk-sans] ++ extraFontPackages;
+  };
+
+  fontsDir = runCommand "onlyoffice-fonts-dir" { } ''
+    mkdir -p $out
+
+    for f in $(find ${onlyoffice-fonts} -type l); do
+      cp -L $f $out/
+    done  
+  '';
+
   runtimeLibs = lib.makeLibraryPath [
     curl
     glibc
@@ -179,7 +196,7 @@ buildFHSEnv {
   targetPkgs = pkgs': [
     curl
     derivation
-    noto-fonts-cjk-sans
+    libGL
   ];
 
   runScript = "/bin/onlyoffice-desktopeditors";
@@ -192,6 +209,11 @@ buildFHSEnv {
         --replace-fail "/usr/bin/onlyoffice-desktopeditors" "$out/bin/onlyoffice-desktopeditors"
   '';
 
+  extraBuildCommands = ''
+    mkdir -p $out/usr/share/
+    ln -s ${fontsDir} $out/usr/share/fonts
+  '';
+
   passthru.updateScript = ./update.sh;
 
   meta = {

```

There are two related issues with onlyoffice on NixOS:

- We don't have /usr/share/fonts, which is where onlyoffice looks for fonts.
- If a given font is a symlink, it's ignored. See https://github.com/ONLYOFFICE/DocumentServer/issues/1859

Since we're running onlyoffice in a bubblewrap container already, what I propose is to add an optional attribute to the package which can be used by users to add fonts to onlyoffice. For example:

```
(onlyoffice-desktopeditors.override {
  extraFontPackages = [ google-fonts ];
})
```

This would pave the way for a onlyoffice NixOS module to use that same attribute to add the system-wide fonts (fonts.packages) to onlyoffice. What do you all think?
