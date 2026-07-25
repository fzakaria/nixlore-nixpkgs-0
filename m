From: "Antoine Cotten" <hello@acotten.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cider-2: prefer RPATH injection to LD_LIBRARY_PATH
Date: Sat, 25 Jul 2026 17:14:01 +0000
Message-ID: <545689.patch.80e24d02b65f@nixpkgs.nixlore.dev>
In-Reply-To: <545689@nixpkgs.nixlore.dev>
References: <545689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545689/commits/80e24d02b65faad060b48239f4b69d021fa93c84
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appends libGL's lib/ directory to the application libraries' RPATH
instead of exporting it in LD_LIBRARY_PATH.

The only reason for us to have libGL as a dependency in Cider is because
ANGLE dlopen's it in the --type=gpu-process subprocess spawned by the
main Cider application.

The LD_LIBRARY_PATH approach works, but it is leaky: those paths are
inherited by every child process and they apply to all dlopens,
including the ones by processes Cider spawns which are unrelated to
gpu-process.
---
 pkgs/by-name/ci/cider-2/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
index 501fd5abebf6..336504260883 100644
--- a/pkgs/by-name/ci/cider-2/package.nix
+++ b/pkgs/by-name/ci/cider-2/package.nix
@@ -35,10 +35,15 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     gtk3
     libgbm
-    libGL
     nspr
     nss
   ];
+  # appendRunpaths is applied to every ELF, including shared libraries.
+  # runtimeDependencies wouldn't work here because autoPatchelfHook rewrites
+  # the RPATH of dynamic executables only, not of shared libraries.
+  appendRunpaths = lib.makeLibraryPath [
+    libGL # libEGL.so.1 is dlopen'd by ANGLE from libGLESv2.so
+  ];
 
   unpackPhase = ''
     runHook preUnpack
@@ -55,12 +60,11 @@ stdenv.mkDerivation (finalAttrs: {
 
     chmod +x $out/lib/cider/Cider
 
-    # The prefixes that follow LD_LIBRARY_PATH are typically injected via wrapGAppsHook3.
+    # The prefixes that follow --add-flags are typically injected via wrapGAppsHook3.
     # We append them manually instead to avoid a double-wrapping.
     makeWrapper $out/lib/cider/Cider $out/bin/cider-2 \
       --add-flags "\$\{NIXOS_OZONE_WL:+\$\{WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true\}\}" \
       --add-flags "--no-sandbox --disable-gpu-sandbox" \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}" \
       --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}" \
       --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}" \
       --prefix GIO_EXTRA_MODULES : "${dconf.lib}/lib/gio/modules" \
