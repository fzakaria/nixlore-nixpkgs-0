From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaper, libswell: fix directory opening
Date: Sun, 23 Nov 2025 12:18:24 +0000
Message-ID: <464248.patch.338e992ec33c@nixpkgs.nixlore.dev>
In-Reply-To: <464248@nixpkgs.nixlore.dev>
References: <464248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464248/commits/338e992ec33c4116373d40a072a04d87cf4ac9be
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace bundled libSwell in reaper. The original one has a hardcoded
path to xdg-open. It's not the best solution, but upstream ignored the
provided patch for a long time and we can't really identify which
version of libswell is bundled.

Also, to make xdg-open work we need to ensure the right version of
openssl is available since it's loaded as a transitive dependency.
---
 pkgs/applications/audio/reaper/default.nix |  7 +++
 pkgs/by-name/li/libswell/package.nix       | 61 ++++++++++++++++++++++
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/li/libswell/package.nix

diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
index 54e266f8ce1a..e557325b0b6d 100644
--- a/pkgs/applications/audio/reaper/default.nix
+++ b/pkgs/applications/audio/reaper/default.nix
@@ -22,6 +22,9 @@
   jackLibrary,
   pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
   libpulseaudio,
+
+  libswell,
+  openssl,
 }:
 
 let
@@ -78,6 +81,7 @@ stdenv.mkDerivation rec {
   runtimeDependencies =
     lib.optionals stdenv.hostPlatform.isLinux [
       gtk3 # libSwell needs libgdk-3.so.0
+      xdg-utils # Required for desktop integration
     ]
     ++ lib.optional jackSupport jackLibrary
     ++ lib.optional pulseaudioSupport libpulseaudio;
@@ -121,6 +125,7 @@ stdenv.mkDerivation rec {
               vlc
               xdotool
               stdenv.cc.cc
+              openssl
             ]
           }"
 
@@ -131,6 +136,8 @@ stdenv.mkDerivation rec {
         substituteInPlace $out/share/applications/cockos-reaper.desktop \
           --replace-fail "Exec=\"$out/opt/REAPER/reaper\"" "Exec=reaper"
 
+        ln -sf "${libswell}/lib/libSwell.so" "$out/opt/REAPER/libSwell.so"
+
         runHook postInstall
       '';
 
diff --git a/pkgs/by-name/li/libswell/package.nix b/pkgs/by-name/li/libswell/package.nix
new file mode 100644
index 000000000000..e64bce2a53de
--- /dev/null
+++ b/pkgs/by-name/li/libswell/package.nix
@@ -0,0 +1,61 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  gtk3,
+  freetype,
+  pkg-config,
+}:
+
+stdenv.mkDerivation {
+  pname = "libswell";
+  version = "unstable-2025-11-23";
+
+  src = fetchFromGitHub {
+    owner = "justinfrankel";
+    repo = "WDL";
+    rev = "c2db86d782b20a6008a88906ae964e71ed2cb099";
+    hash = "sha256-Z7I194DGP2ml4loTKOIXolWzopxpN9tzVUbLgJBzaDQ=";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/justinfrankel/WDL/commit/08677fc16e8f1c165070d65033fba50fc0ac7f71.patch";
+      hash = "sha256-/tHMHi8Zs2GHTHjn75fdzUQTOb7aQ51zumsBERXTUGk=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    gtk3
+    freetype
+  ];
+
+  preBuild = ''
+    cd WDL/swell
+  '';
+
+  installPhase = ''
+    mkdir -p "$out"/lib
+    cp libSwell.${if stdenv.isDarwin then "dylib" else "so"} "$out"/lib
+  '';
+
+  meta = with lib; {
+    description = "Simple Windows Emulation Layer";
+    homepage = "https://www.cockos.com/wdl/";
+    license = licenses.unfree; # possibly? see homepage
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    maintainers = with maintainers; [
+      viraptor
+    ];
+  };
+}
