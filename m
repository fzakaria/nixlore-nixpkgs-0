From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: fix ubxtool failed to import pyserial
Date: Wed, 17 Sep 2025 11:12:32 +0000
Message-ID: <442603.c3302502500@nixpkgs.nixlore.dev>
In-Reply-To: <442603@nixpkgs.nixlore.dev>
References: <442603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442603#issuecomment-3302502500
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin builds were already failing before this PR https://hydra.nixos.org/build/306069648

reported to build on older macOS version (my macOS 26 build still fails)

here's a little patch to disable manpage generation for the main binary in case anyone needs it, but i'll merge this one as is

```patch
diff --git i/pkgs/by-name/fo/foxtrotgps/package.nix w/pkgs/by-name/fo/foxtrotgps/package.nix
index 62419c9bc2d7..11a40e0d6589 100644
--- i/pkgs/by-name/fo/foxtrotgps/package.nix
+++ w/pkgs/by-name/fo/foxtrotgps/package.nix
@@ -72,19 +72,30 @@ stdenv.mkDerivation {
     chmod -R u+w $sourceRoot/doc/screenshots
   '';

-  # Remove when foxtrotgps supports gpsd 3.23.1
-  # Patch for compatibility with gpsd 3.23.1. This was added for foxtrotgps
-  # 1.2.2+331. The command can be removed if the build of a newer version
-  # succeeds without it.
-  postPatch = ''
-    substituteInPlace src/gps_functions.c --replace "STATUS_NO_FIX" "STATUS_UNK"
+  patchPhase = ''
+    runHook prePatch
+  ''
+  + ''
+    # Remove when foxtrotgps supports gpsd 3.23.1
+    # Patch for compatibility with gpsd 3.23.1. This was added for foxtrotgps
+    # 1.2.2+331. The command can be removed if the build of a newer version
+    # succeeds without it.
+    substituteInPlace src/gps_functions.c --replace-fail "STATUS_NO_FIX" "STATUS_UNK"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Disable manpage for main binary on Darwin
+    # help2man errors out due to sandbox issues
+    substituteInPlace doc/Makefile.am --replace-fail "man_MANS = foxtrotgps.1" "man_MANS = "
+  ''
+  + ''
+    runHook postPatch
   '';

   preConfigure = ''
     intltoolize --automake --copy --force
   '';

-  meta = with lib; {
+  meta = {
     description = "GPS/GIS application optimized for small screens";
     longDescription = ''
       An easy to use, free & open-source GPS/GIS application that works well on
@@ -93,8 +104,8 @@ stdenv.mkDerivation {
       innovation.
     '';
     homepage = "https://www.foxtrotgps.org/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ wucke13 ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ wucke13 ];
   };
 }
```
