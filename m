From: "Agustin Mista" <agustin@mista.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] gnomeExtensions.forge: package manually
Date: Fri, 12 Dec 2025 22:24:15 +0000
Message-ID: <470269.patch.c9cd7e1a9e3d@nixpkgs.nixlore.dev>
In-Reply-To: <470269@nixpkgs.nixlore.dev>
References: <470269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470269/commits/c9cd7e1a9e3d9d9796ce43804f797c1693341520
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This extension has not gotten a new release in while, and the latest one
in the GNOME extension repository is not compatible with GNOME 49. This
commit replaces that one with a new one manually packaged directly from
GitHub, and which includes fixes to make it work with GNOME 49 again.

(cherry picked from commit 1db54da55a20a3d35526802dbff72b817d03b905)
---
 .../gnome/extensions/forge/default.nix        | 54 +++++++++++++++++++
 .../gnome/extensions/manuallyPackaged.nix     |  1 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/desktops/gnome/extensions/forge/default.nix

diff --git a/pkgs/desktops/gnome/extensions/forge/default.nix b/pkgs/desktops/gnome/extensions/forge/default.nix
new file mode 100644
index 000000000000..f51bfd14205c
--- /dev/null
+++ b/pkgs/desktops/gnome/extensions/forge/default.nix
@@ -0,0 +1,54 @@
+{
+  fetchFromGitHub,
+  glib,
+  lib,
+  stdenv,
+  ...
+}:
+let
+  uuid = "forge@jmmaranan.com";
+in
+stdenv.mkDerivation {
+  pname = "gnome-shell-extension-forge";
+  version = "49.2-development";
+
+  src = fetchFromGitHub {
+    owner = "forge-ext";
+    repo = "forge";
+    rev = "701e7587e88fd51cc10e0f2fc5124ac61c82cf1c";
+    hash = "sha256-yKBH4Hv4b0CUVubsfs8a8fg3nIuogvGp5DJT/HjBcns=";
+  };
+
+  nativeBuildInputs = [ glib ];
+
+  buildPhase = ''
+    runHook preBuild
+    glib-compile-schemas --strict schemas
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/gnome-shell/extensions/
+    cp -r -T . $out/share/gnome-shell/extensions/${uuid}
+    # The makefile autogenerates a lib/prefs/metadata.js with a list of
+    # developers. We can just hardcode an empty one to avoid having to read the
+    # git history during the derivation.
+    echo "export const developers = []" > \
+      $out/share/gnome-shell/extensions/${uuid}/lib/prefs/metadata.js
+    runHook postInstall
+  '';
+
+  passthru = {
+    extensionPortalSlug = "forge";
+    extensionUuid = uuid;
+  };
+
+  meta = {
+    description = "Tiling and window manager for GNOME";
+    homepage = "https://extensions.gnome.org/extension/4481/forge/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ agustinmista ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
index 0ed4252b48f4..041123ef196e 100644
--- a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
+++ b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
@@ -5,6 +5,7 @@
   "clock-override@gnomeshell.kryogenix.org" = callPackage ./clock-override { };
   "drop-down-terminal@gs-extensions.zzrough.org" = callPackage ./drop-down-terminal { };
   "EasyScreenCast@iacopodeenosee.gmail.com" = callPackage ./EasyScreenCast { };
+  "forge@jmmaranan.com" = callPackage ./forge { };
   "gsconnect@andyholmes.github.io" = callPackage ./gsconnect { };
   "guillotine@fopdoodle.net" = callPackage ./guillotine { };
   "impatience@gfxmonk.net" = callPackage ./impatience { };
