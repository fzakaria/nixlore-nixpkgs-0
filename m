From: "Kevin Hoos" <kevin@4roku.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] servitacto: init at 1.0.3
Date: Wed, 14 Oct 2026 23:11:26 +0000
Message-ID: <574186.patch.8c3a7df51d61@nixpkgs.nixlore.dev>
In-Reply-To: <574186@nixpkgs.nixlore.dev>
References: <574186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574186/commits/8c3a7df51d61b1cfc4802e6baa0df46d481e15c1
X-GitHub-Login: servitacto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  6 +++
 pkgs/by-name/se/servitacto/package.nix | 62 ++++++++++++++++++++++++++
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/se/servitacto/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ff3b66bfbf2e..95f4a97c865c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -26685,6 +26685,12 @@
     name = "Serval";
     keys = [ { fingerprint = "A317 37B3 693C 921B 480C  C629 4A2A AAA3 82F8 294C"; } ];
   };
+  servitacto = {
+    email = "developer@servitacto.com";
+    github = "servitacto";
+    githubId = 325018291;
+    name = "ServiTacto";
+  };
   sestrella = {
     email = "sestrella.me@gmail.com";
     github = "sestrella";
diff --git a/pkgs/by-name/se/servitacto/package.nix b/pkgs/by-name/se/servitacto/package.nix
new file mode 100644
index 000000000000..6f2b60802ebe
--- /dev/null
+++ b/pkgs/by-name/se/servitacto/package.nix
@@ -0,0 +1,62 @@
+# Meant to become nixpkgs' pkgs/by-name/se/servitacto/package.nix — written
+# to that directory's current naming/callPackage convention so it can be
+# copied in with minimal changes when Kevin submits the PR himself (see
+# README.md in this directory). Uses appimageTools.wrapType2, nixpkgs'
+# standard pattern for packaging a pre-built Electron AppImage (the same
+# "don't rebuild from source, just wrap/extract the real binary" approach
+# as packaging/aur/PKGBUILD and packaging/copr/servitacto.spec — this is
+# a proprietary, closed-build app, there's no source to build from).
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+let
+  pname = "servitacto";
+  version = "1.0.3";
+
+  src = fetchurl {
+    url = "https://servitacto-public-releases-765148471844.s3.us-east-1.amazonaws.com/desktop/linux/ServiTacto-${version}.AppImage";
+    # Real sha256 of the AppImage produced by the ServiTactoDesktopLinux-dev
+    # CodeBuild run on 2026-10-14 (bumped from the stale 1.0.0 this pointed
+    # at before — same version used for the Flathub/Snapcraft submissions
+    # done the same day), converted to SRI form via
+    # `nix hash convert --to sri --hash-algo sha256 <hex-sha256sum>`.
+    hash = "sha256-ODoM4jBk8Nr7xZAIGo3qgkWf3MxaMjIQ8OZXwLZ9330=";
+  };
+
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands = ''
+    install -Dm444 ${appimageContents}/servitacto.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/servitacto.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+
+    # Most pre-built Electron AppImages embed their own icon — extract it
+    # from the unpacked contents rather than sourcing a second URL, same
+    # approach as the AUR/Copr/OBS packages. Falls back to no icon
+    # (generic one shows in app launchers) if extraction finds nothing;
+    # not fatal to the build.
+    if [ -f ${appimageContents}/servitacto.png ]; then
+      install -Dm444 ${appimageContents}/servitacto.png \
+        $out/share/icons/hicolor/512x512/apps/servitacto.png
+    fi
+  '';
+
+  meta = {
+    description = "Field service management desktop client — service orders, GPS timeclock, procurement, and billing";
+    homepage = "https://servitacto.com";
+    # Proprietary, all rights reserved — Hoos Works — see this repo's
+    # LICENSE file. unfree (not a SPDX-listed license) is nixpkgs'
+    # convention for exactly this case.
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ lib.maintainers.servitacto ];
+    mainProgram = "servitacto";
+  };
+}
