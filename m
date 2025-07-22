From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: boost182.aarch64-darwin
Date: Tue, 22 Jul 2025 14:00:09 +0000
Message-ID: <426934.c3102871916@nixpkgs.nixlore.dev>
In-Reply-To: <426934@nixpkgs.nixlore.dev>
References: <426934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426934#issuecomment-3102871916
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure what to say, but applying the following patch:

```diff
diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index d7edcbfba414..044070d64f6e 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -10,7 +10,6 @@
   fixDarwinDylibNames,
   libiconv,
   libxcrypt,
-  sanitiseHeaderPathsHook,
   makePkgconfigItem,
   copyPkgconfigItems,
   boost-build,
@@ -347,7 +346,6 @@ stdenv.mkDerivation {
     which
     boost-build
     copyPkgconfigItems
-    sanitiseHeaderPathsHook
   ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
   buildInputs =
     [
@@ -396,15 +394,15 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  preFixup = ''
-    # Strip UTF‐8 BOMs for `sanitiseHeaderPathsHook`.
-    cd "$dev" && find include \( -name '*.hpp' -or -name '*.h' -or -name '*.ipp' \) \
-      -exec sed '1s/^\xef\xbb\xbf//' -i '{}' \;
-  '';
-
-  postFixup = lib.optionalString stdenv.hostPlatform.isMinGW ''
-    $RANLIB "$out/lib/"*.a
-  '';
+  postFixup =
+    ''
+      # Make boost header paths relative so that they are not runtime dependencies
+      cd "$dev" && find include \( -name '*.hpp' -or -name '*.h' -or -name '*.ipp' \) \
+        -exec sed '1s/^\xef\xbb\xbf//;1i#line 1 "{}"' -i '{}' \;
+    ''
+    + lib.optionalString stdenv.hostPlatform.isMinGW ''
+      $RANLIB "$out/lib/"*.a
+    '';
 
   outputs = [
     "out"

```

which reverts commit `acf5191` will make Boost compile again..


My (very wild and most probably not accurate) guess is that somehow the `sanitiseHeaderPaths` function creates an invalid reference, which is then picked up by the `sigtool`, which fails.

I think it could be a good idea to temporarily revert this commit to make all the apps which depend on boost on Darwin to compile again?
