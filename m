From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wine: Make `base.nix` and `package.nix` not know about `wineRelease`
Date: Thu, 05 Feb 2026 21:09:12 +0000
Message-ID: <487421.patch.1fe346227689@nixpkgs.nixlore.dev>
In-Reply-To: <487421@nixpkgs.nixlore.dev>
References: <487421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487421/commits/1fe346227689ffe4f10789f857e0c4c1ec9a7272
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wineRelease` is a higher-level "policy argument" --- it makes sense
that there are different versions/variations of wine being built, and
those have names. But conversely, it is far for clear what sort of
concrete changes these flags actually effect in the package recipe.

It turns out, the answer for the lower-level `base.nix` is: "not that
much". So it is better to just replace this flag with lower-level knobs
that "just do one thing", and are not choosing from within some
underspecified set of variations (freeform string is misleading).

We move the "policy choice" logic to `default.nix`, despite the fact
that we want to get rid of that indirection longer term (`base.nix`,
`packages.nix`, and `wine-packages.nix` are surely enough already!) this
is because by doing so, we keep back compat (while still doing our
cleanup), allowing this cleanup commit to also be backported.

Finally, we do the `-std=gnu17` forcing for yabridge with
`overrideAttrs` as its a temp hack anyways, and not really worth a
permenant flag.
---
 pkgs/applications/emulators/wine/base.nix     |   9 +-
 pkgs/applications/emulators/wine/default.nix  | 120 ++++++++++++------
 pkgs/applications/emulators/wine/packages.nix |  25 +---
 3 files changed, 91 insertions(+), 63 deletions(-)

diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index ff6a01114671..734cc4cf2815 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -18,7 +18,7 @@
   pkg-config,
   nixosTests,
   supportFlags,
-  wineRelease,
+  pnameSuffix ? "",
   patches,
   moltenvk,
   buildScript ? null,
@@ -95,9 +95,7 @@ stdenv.mkDerivation (
   // {
     inherit version src;
 
-    pname =
-      prevName
-      + lib.optionalString (wineRelease != "stable" && wineRelease != "unstable") "-${wineRelease}";
+    pname = prevName + pnameSuffix;
 
     # Fixes "Compiler cannot create executables" building wineWow with mingwSupport
     strictDeps = true;
@@ -267,7 +265,8 @@ stdenv.mkDerivation (
         )
       )
     );
-    env.NIX_CFLAGS_COMPILE = lib.optionalString (wineRelease == "yabridge") "-std=gnu17";
+    # Just here to avoid rebuilds for now.
+    env.NIX_CFLAGS_COMPILE = "";
 
     # Don't shrink the ELF RPATHs in order to keep the extra RPATH
     # elements specified above.
diff --git a/pkgs/applications/emulators/wine/default.nix b/pkgs/applications/emulators/wine/default.nix
index af3bb80b02c0..5244bc9ea7e5 100644
--- a/pkgs/applications/emulators/wine/default.nix
+++ b/pkgs/applications/emulators/wine/default.nix
@@ -47,44 +47,84 @@
   moltenvk, # Allow users to override MoltenVK easily
 }:
 
-lib.getAttr wineBuild (
-  callPackage ./packages.nix {
-    inherit wineRelease;
-    supportFlags = {
-      inherit
-        alsaSupport
-        cairoSupport
-        cupsSupport
-        cursesSupport
-        dbusSupport
-        embedInstallers
-        fontconfigSupport
-        gettextSupport
-        gphoto2Support
-        gstreamerSupport
-        gtkSupport
-        krb5Support
-        mingwSupport
-        netapiSupport
-        odbcSupport
-        openclSupport
-        openglSupport
-        pcapSupport
-        pulseaudioSupport
-        saneSupport
-        sdlSupport
-        tlsSupport
-        udevSupport
-        usbSupport
-        v4lSupport
-        vaSupport
-        vulkanSupport
-        waylandSupport
-        x11Support
-        ffmpegSupport
-        xineramaSupport
-        ;
+let
+  sources = callPackage ./sources.nix { };
+
+  # Map user-facing release names to sources, pname suffix, and staging flag
+  releaseInfo = {
+    stable = {
+      src = sources.stable;
+      useStaging = false;
+    };
+    unstable = {
+      src = sources.unstable;
+      useStaging = false;
+    };
+    # Many versions have a "staging" variant, but when we say "staging",
+    # the version we want to use is "unstable".
+    staging = {
+      src = sources.unstable;
+      pnameSuffix = "-staging";
+      useStaging = true;
+    };
+    # "yabridge" enables staging too --- we are not interested in
+    # yabridge without the staging patches applied.
+    yabridge = {
+      src = sources.yabridge;
+      pnameSuffix = "-yabridge";
+      useStaging = true;
+    };
+  };
+
+  baseWine = lib.getAttr wineBuild (
+    callPackage ./packages.nix (
+      releaseInfo.${wineRelease}
+      // {
+        supportFlags = {
+          inherit
+            alsaSupport
+            cairoSupport
+            cupsSupport
+            cursesSupport
+            dbusSupport
+            embedInstallers
+            fontconfigSupport
+            gettextSupport
+            gphoto2Support
+            gstreamerSupport
+            gtkSupport
+            krb5Support
+            mingwSupport
+            netapiSupport
+            odbcSupport
+            openclSupport
+            openglSupport
+            pcapSupport
+            pulseaudioSupport
+            saneSupport
+            sdlSupport
+            tlsSupport
+            udevSupport
+            usbSupport
+            v4lSupport
+            vaSupport
+            vulkanSupport
+            waylandSupport
+            x11Support
+            ffmpegSupport
+            xineramaSupport
+            ;
+        };
+        inherit moltenvk;
+      }
+    )
+  );
+in
+if wineRelease == "yabridge" then
+  baseWine.overrideAttrs (old: {
+    env = old.env // {
+      NIX_CFLAGS_COMPILE = "-std=gnu17";
     };
-    inherit moltenvk;
-  }
-)
+  })
+else
+  baseWine
diff --git a/pkgs/applications/emulators/wine/packages.nix b/pkgs/applications/emulators/wine/packages.nix
index 6070c68b64c2..db91a073baec 100644
--- a/pkgs/applications/emulators/wine/packages.nix
+++ b/pkgs/applications/emulators/wine/packages.nix
@@ -7,7 +7,9 @@
   callPackage,
   replaceVars,
   moltenvk,
-  wineRelease ? "stable",
+  src,
+  pnameSuffix ? "",
+  useStaging ? false,
   supportFlags,
   # Staging native build deps
   autoconf,
@@ -18,19 +20,6 @@
 }:
 
 let
-  sources = callPackage ./sources.nix { };
-
-  # "staging" of course enables staging, but for "yabridge" we do too
-  # --- we are not interested in yabridge without the staging patches
-  # applied.
-  useStaging = wineRelease == "staging" || wineRelease == "yabridge";
-
-  # Map wineRelease to actual source. Many versions have a "staging"
-  # variant, but when we say "staging", the version we want to use is
-  # "unstable".
-  baseRelease = if wineRelease == "staging" then "unstable" else wineRelease;
-
-  src = lib.getAttr baseRelease (callPackage ./sources.nix { });
   inherit (src)
     version
     patches
@@ -48,7 +37,7 @@ in
       supportFlags
       patches
       moltenvk
-      wineRelease
+      pnameSuffix
       useStaging
       # Forcing these `nativeBuildInputs` used in the `staging` to come
       # from ambient `pkgs`, rather than being provided by
@@ -76,7 +65,7 @@ in
       supportFlags
       patches
       moltenvk
-      wineRelease
+      pnameSuffix
       useStaging
       ;
     pkgArches = [ pkgs ];
@@ -98,7 +87,7 @@ in
       supportFlags
       patches
       moltenvk
-      wineRelease
+      pnameSuffix
       useStaging
       ;
     stdenv = stdenv_32bit;
@@ -132,7 +121,7 @@ in
       version
       patches
       moltenvk
-      wineRelease
+      pnameSuffix
       useStaging
       ;
     supportFlags = supportFlags // {
