From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: drop openssl_1_1
Date: Sun, 14 Jun 2026 16:21:16 +0000
Message-ID: <531298.c4702340245@nixpkgs.nixlore.dev>
In-Reply-To: <531298@nixpkgs.nixlore.dev>
References: <531298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531298#issuecomment-4702340245
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4200 only announced the deprecation, the old plugin host is still there for now.

Looking at 4200, it seems even `plugin_host-3.8` crashes without `openssl_1_1.

For `sublime4-dev` (4205), it actually appears that removing the `plugin_host-3.3` binary gets rid of the warning even without any settings change. Though doing so will disable packages, including those that are needed for core features (see that e.g. Edit → Sort Lines is grayed out). Fortunately, it looks like it is actually possible to include default settings into a package, which seems to fix that.

So I would be in favour of doing that and marking stable as broken:


```patch
diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
index be77793c7964..36e7a4b4896c 100644
--- a/pkgs/applications/editors/sublime/4/common.nix
+++ b/pkgs/applications/editors/sublime/4/common.nix
@@ -22,7 +22,6 @@
   writeShellScript,
   common-updater-scripts,
   curl,
-  openssl_1_1,
   openssl_3_5,
   bzip2,
   sqlite,
@@ -33,7 +32,6 @@ let
   packageAttribute = "sublime4${lib.optionalString dev "-dev"}";
   binaries = [
     "sublime_text"
-    "plugin_host-3.3"
     "plugin_host-3.${if lib.versionAtLeast buildVersion "4205" then "14" else "8"}"
     crashHandlerBinary
   ];
@@ -55,7 +53,6 @@ let
     libxtst
     glib
     libglvnd
-    openssl_1_1
     gtk3
     cairo
     pango
@@ -88,6 +85,8 @@ let
     buildPhase = ''
       runHook preBuild
 
+      rm plugin_host-3.3
+
       for binary in ${builtins.concatStringsSep " " binaries}; do
         patchelf \
           --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
@@ -95,6 +94,8 @@ let
           $binary
       done
 
+      echo '{"disable_plugin_host_3.3": true}' > Packages/Preferences.sublime-settings
+
       # Unable to get plugin_host-3.14 not crash with Python from Nixpkgs
       ${lib.optionalString (lib.versionAtLeast buildVersion "4205") "patchelf --set-rpath ${
         lib.makeLibraryPath [
@@ -223,6 +224,8 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
+    # Packages, including core ones, do not run without plug-in host depending on insecure OpenSSL.
+    broken = lib.versionOlder buildVersion "4205";
     platforms = [
       "aarch64-linux"
       "x86_64-linux"
```
