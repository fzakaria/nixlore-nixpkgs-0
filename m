From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] irori: init at 1.5.0
Date: Mon, 30 Nov 2026 20:17:54 +0000
Message-ID: <595775.patch.e8c7fc89e4ad@nixpkgs.nixlore.dev>
In-Reply-To: <595775@nixpkgs.nixlore.dev>
References: <595775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595775/commits/e8c7fc89e4adb653a20512dceb1eb26888066d52
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/irori-app/irori/releases/tag/v1.5.0
---
 pkgs/by-name/ir/irori/package.nix | 68 +++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ir/irori/package.nix

diff --git a/pkgs/by-name/ir/irori/package.nix b/pkgs/by-name/ir/irori/package.nix
new file mode 100644
index 000000000000..2d6a15dea927
--- /dev/null
+++ b/pkgs/by-name/ir/irori/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  irori-unwrapped,
+  steam,
+  extraEnv ? { },
+  extraLibraries ? pkgs: [ ],
+  extraPkgs ? pkgs: [ ],
+  extraProfile ? "",
+}:
+
+steam.buildRuntimeEnv {
+  inherit (irori-unwrapped) version;
+  inherit extraProfile;
+
+  pname = "irori";
+
+  # FUSE can't mount inside bwrap
+  extraEnv = {
+    APPIMAGE_EXTRACT_AND_RUN = "1";
+  }
+  // extraEnv;
+
+  extraInstallCommands = ''
+    ln -s ${irori-unwrapped}/share $out/share
+  '';
+
+  extraLibraries =
+    pkgs:
+    with pkgs;
+    [
+      alsa-lib
+      cups
+      dbus
+      fontconfig
+      freetype
+      glib
+      gnutls
+      gst_all_1.gst-libav
+      gst_all_1.gst-plugins-bad
+      gst_all_1.gst-plugins-base
+      gst_all_1.gst-plugins-good
+      gst_all_1.gst-plugins-ugly
+      gst_all_1.gstreamer
+      krb5
+      libpulseaudio
+      libusb1
+      libv4l
+      libxcomposite
+      libxcursor
+      libxi
+      libxinerama
+      libxkbcommon
+      libxrandr
+      libxrender
+      libxxf86vm
+      ocl-icd
+      sdl2-compat
+    ]
+    ++ extraLibraries pkgs;
+
+  extraPkgs = pkgs: [ irori-unwrapped ] ++ extraPkgs pkgs;
+  privateTmp = false;
+  runScript = lib.getExe irori-unwrapped;
+
+  meta = irori-unwrapped.meta // {
+    platforms = [ "x86_64-linux" ];
+  };
+}
