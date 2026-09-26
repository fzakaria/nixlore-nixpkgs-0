From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quicklook-video{_2,_3}: init at 2.24, 3.12
Date: Sat, 26 Sep 2026 11:49:25 +0000
Message-ID: <567150.patch.5f544828c2d0@nixpkgs.nixlore.dev>
In-Reply-To: <567150@nixpkgs.nixlore.dev>
References: <567150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567150/commits/5f544828c2d09dcef02c3324a078d3dd8f1a74ab
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default quicklook-video to quicklook-video_3.
---
 pkgs/by-name/qu/quicklook-video/2.nix       |  7 ++
 pkgs/by-name/qu/quicklook-video/3.nix       |  7 ++
 pkgs/by-name/qu/quicklook-video/generic.nix | 79 +++++++++++++++++++++
 pkgs/by-name/qu/quicklook-video/package.nix |  3 +
 pkgs/top-level/all-packages.nix             |  9 +++
 5 files changed, 105 insertions(+)
 create mode 100644 pkgs/by-name/qu/quicklook-video/2.nix
 create mode 100644 pkgs/by-name/qu/quicklook-video/3.nix
 create mode 100644 pkgs/by-name/qu/quicklook-video/generic.nix
 create mode 100644 pkgs/by-name/qu/quicklook-video/package.nix

diff --git a/pkgs/by-name/qu/quicklook-video/2.nix b/pkgs/by-name/qu/quicklook-video/2.nix
new file mode 100644
index 000000000000..afdce03f05f8
--- /dev/null
+++ b/pkgs/by-name/qu/quicklook-video/2.nix
@@ -0,0 +1,7 @@
+{ callPackage }:
+
+callPackage ./generic.nix { } {
+  version = "2.24";
+  hash = "sha256-VvAHYolngI8rcP2pzRGuZ4GB7yIQeQPrWeQZwPkUM0g=";
+  minimumMacOSVersion = "12";
+}
diff --git a/pkgs/by-name/qu/quicklook-video/3.nix b/pkgs/by-name/qu/quicklook-video/3.nix
new file mode 100644
index 000000000000..29557afeb990
--- /dev/null
+++ b/pkgs/by-name/qu/quicklook-video/3.nix
@@ -0,0 +1,7 @@
+{ callPackage }:
+
+callPackage ./generic.nix { } {
+  version = "3.12";
+  hash = "sha256-w2f3PuSgJTu2KCVktAaVTh17hU+s8u9z3YoKwCwbp+g=";
+  minimumMacOSVersion = "26";
+}
diff --git a/pkgs/by-name/qu/quicklook-video/generic.nix b/pkgs/by-name/qu/quicklook-video/generic.nix
new file mode 100644
index 000000000000..5b36883ff698
--- /dev/null
+++ b/pkgs/by-name/qu/quicklook-video/generic.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+  nix-update-script,
+}:
+
+{
+  version,
+  hash,
+  minimumMacOSVersion,
+}:
+
+stdenvNoCC.mkDerivation (
+  finalAttrs:
+  let
+    majorVersion = lib.versions.major finalAttrs.version;
+    releaseVersion = lib.replaceStrings [ "." ] [ "" ] finalAttrs.version;
+    upstreamUrl = "https://github.com/Marginal/QuickLookVideo";
+  in
+  {
+    pname = "quicklook-video";
+    inherit version;
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    src = fetchurl {
+      url = "${upstreamUrl}/releases/download/rel-${releaseVersion}/QLVideo_${releaseVersion}.dmg";
+      inherit hash;
+    };
+
+    nativeBuildInputs = [ undmg ];
+
+    sourceRoot = "QuickLook Video.app";
+
+    # Preserve the upstream signatures of the app and its embedded extensions.
+    dontFixup = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out/Applications/QuickLook Video.app"
+      cp -R . "$out/Applications/QuickLook Video.app"
+
+      runHook postInstall
+    '';
+
+    passthru.updateScript = nix-update-script {
+      attrPath = "quicklook-video_${majorVersion}";
+      extraArgs = [
+        # Older release series may no longer appear in GitHub's Atom feed.
+        "--use-github-releases"
+        # Capture groups turn tags such as rel-312 into version 3.12.
+        "--version-regex=^rel-(${majorVersion})([0-9]+)$"
+        "--override-filename=pkgs/by-name/qu/quicklook-video/${majorVersion}.nix"
+      ];
+    };
+
+    meta = {
+      description = "Finder thumbnails, Quick Look previews, and media metadata (requires macOS ${minimumMacOSVersion}+)";
+      longDescription = ''
+        QuickLook Video adds Finder thumbnails, Quick Look previews, and
+        metadata support for additional media formats.
+
+        Requires macOS ${minimumMacOSVersion} or later.
+
+        Launch the app once after installation to register its extensions.
+      '';
+      homepage = upstreamUrl;
+      changelog = "${upstreamUrl}/releases/tag/rel-${releaseVersion}";
+      license = lib.licenses.gpl2Plus;
+      maintainers = with lib.maintainers; [ kinnrai ];
+      platforms = lib.platforms.darwin;
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    };
+  }
+)
diff --git a/pkgs/by-name/qu/quicklook-video/package.nix b/pkgs/by-name/qu/quicklook-video/package.nix
new file mode 100644
index 000000000000..5a36abfe522a
--- /dev/null
+++ b/pkgs/by-name/qu/quicklook-video/package.nix
@@ -0,0 +1,3 @@
+{ callPackage }:
+
+callPackage ./3.nix { }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4cce505519d7..f28cc9fea8d8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9007,6 +9007,15 @@ with pkgs;
   qmplay2-qt5 = qmplay2.override { qtVersion = "5"; };
   qmplay2-qt6 = qmplay2.override { qtVersion = "6"; };
 
+  inherit
+    ({
+      quicklook-video_2 = callPackage ../by-name/qu/quicklook-video/2.nix { };
+      quicklook-video_3 = callPackage ../by-name/qu/quicklook-video/3.nix { };
+    })
+    quicklook-video_2
+    quicklook-video_3
+    ;
+
   quasselClient = quassel.override {
     monolithic = false;
     client = true;
