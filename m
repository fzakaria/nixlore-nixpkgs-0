From: "dmfrpro" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spflashtool6: init at 6.2228
Date: Sun, 18 Oct 2026 02:27:28 +0000
Message-ID: <575466.patch.2156dcebe4af@nixpkgs.nixlore.dev>
In-Reply-To: <575466@nixpkgs.nixlore.dev>
References: <575466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575466/commits/2156dcebe4af52e3abe8f0e0aa556b06914f7a28
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Kimi:K3 [Kimi Code]
---
 pkgs/tools/misc/spflashtool/default.nix       |   1 +
 .../misc/spflashtool/spflashtool6-patches.py  |  24 +++++
 pkgs/tools/misc/spflashtool/spflashtool6.nix  |  95 ++++++++++++++++++
 pkgs/tools/misc/spflashtool/spflashtool6.png  | Bin 0 -> 48558 bytes
 pkgs/top-level/all-packages.nix               |   1 +
 5 files changed, 121 insertions(+)
 create mode 100644 pkgs/tools/misc/spflashtool/spflashtool6-patches.py
 create mode 100644 pkgs/tools/misc/spflashtool/spflashtool6.nix
 create mode 100644 pkgs/tools/misc/spflashtool/spflashtool6.png

diff --git a/pkgs/tools/misc/spflashtool/default.nix b/pkgs/tools/misc/spflashtool/default.nix
index ef6114672ace..2fc52a15cbe3 100644
--- a/pkgs/tools/misc/spflashtool/default.nix
+++ b/pkgs/tools/misc/spflashtool/default.nix
@@ -2,4 +2,5 @@
 
 {
   spflashtool5 = callPackage ./spflashtool5.nix { };
+  spflashtool6 = callPackage ./spflashtool6.nix { };
 }
diff --git a/pkgs/tools/misc/spflashtool/spflashtool6-patches.py b/pkgs/tools/misc/spflashtool/spflashtool6-patches.py
new file mode 100644
index 000000000000..30dd6eb161a4
--- /dev/null
+++ b/pkgs/tools/misc/spflashtool/spflashtool6-patches.py
@@ -0,0 +1,24 @@
+# Binary patches for SP Flash Tool 6, applied by r2patch.py.
+# Offsets are file offsets into SPFlashToolV6 of SP_Flash_Tool_v6.2228_Linux.
+#
+# The UI hardcodes light backgrounds via stylesheets while taking text
+# colors from the palette, making it unreadable under dark themes. NUL the
+# first byte of each selector/property string (they sit in NUL-padded
+# .rodata), so Qt sees an empty string and ignores the rule, making widgets
+# follow the system theme in both light and dark palettes.
+
+HUNKS = {
+    "spflashtool6": [
+        (0x1181F0, b"QMenu {", b"\x00Menu {"),
+        (0x119480, b"background-color:", b"\x00ackground-color:"),
+        (0x11A0D0, b"QHeaderView::section", b"\x00HeaderView::section"),
+        (0x11ADF0, b"border: 1px solid", b"\x00order: 1px solid"),
+        (0x11E030, b"alternate-background-color", b"\x00lternate-background-color"),
+        (0x11E0C8, b"QTabBar::tab:selected", b"\x00TabBar::tab:selected"),
+        # Help/status HTML uses hardcoded black text, unreadable on dark
+        # palettes: `span style=" color:#000000;"` (three occurrences)
+        (0x11C51B, b"000000", b"808080"),
+        (0x2E769B, b"000000", b"808080"),
+        (0x2EA4A4, b"000000", b"808080"),
+    ],
+}
diff --git a/pkgs/tools/misc/spflashtool/spflashtool6.nix b/pkgs/tools/misc/spflashtool/spflashtool6.nix
new file mode 100644
index 000000000000..fe749e56867c
--- /dev/null
+++ b/pkgs/tools/misc/spflashtool/spflashtool6.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  autoPatchelfHook,
+  python3,
+  qt5,
+  udevCheckHook,
+  copyDesktopItems,
+}:
+let
+  common = callPackage ./common.nix { };
+
+  major = "6";
+  minor = "2228";
+
+  optionIni = common.mkOptionIni "spflashtool6-option.ini" {
+    Trace = {
+      DALogLevel = "INFO";
+      DALogChannel = "UART";
+    };
+    Conn.BaudRate = 3;
+    Download.BootToFastMode = false;
+    ModemManager.CheckKernelVersion = true;
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "spflashtool${major}";
+  version = "${major}.${minor}";
+
+  src = common.mkSrc {
+    inherit (finalAttrs) version;
+    hash = "sha256-UDLHA9MATJwMJ91/yqUnsC0+lhZNNsL5E/baT2YotTg=";
+  };
+
+  desktopItem = common.mkDesktopItem major;
+  desktopItems = [ finalAttrs.desktopItem ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    qt5.wrapQtAppsHook
+    copyDesktopItems
+    (python3.withPackages (ps: [ ps.r2pipe ]))
+    udevCheckHook
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  doInstallCheck = true;
+
+  buildInputs = with qt5; [
+    qtbase
+    qtserialport
+    qtxmlpatterns
+  ];
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  qtWrapperArgs =
+    let
+      runtimeLibs = with qt5; [
+        qtbase
+        qtserialport
+        qtxmlpatterns
+      ];
+    in
+    [
+      "--set"
+      "LD_LIBRARY_PATH"
+      (lib.makeLibraryPath runtimeLibs)
+    ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm0644 $src/{libflash,libimagechecker}.1.0.0.so $src/libsla_challenge.so -t $out/lib/
+    install -Dm0755 $src/SPFlashToolV6 $out/bin/spflashtool6
+
+    python3 ${./r2patch.py} ${./spflashtool6-patches.py} $out/bin
+
+    install -Dm0644 $src/console_mode.xsd $src/readback_ui_bak.xsd -t $out/bin/
+    install -Dm0644 ${optionIni} $out/bin/option.ini
+    install -Dm0644 $src/99-ttyacms.rules \
+      $out/lib/udev/rules.d/99-ttyacms.rules
+
+    install -Dm0644 ${./spflashtool6.png} \
+      $out/share/icons/hicolor/256x256/apps/spflashtool6.png
+
+    runHook postInstall
+  '';
+
+  meta = common.mkMeta { inherit major minor; };
+})
diff --git a/pkgs/tools/misc/spflashtool/spflashtool6.png b/pkgs/tools/misc/spflashtool/spflashtool6.png
new file mode 100644
index 0000000000000000000000000000000000000000..51c4bf1f08bee0e19eaa20dc0c3ce01079b388d5
GIT binary patch
literal 48558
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

literal 0
HcmV?d00001

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 02e324e04541..9ace4508a7aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2770,6 +2770,7 @@ with pkgs;
 
   spflashtool5 = spflashtoolPackages.spflashtool5;
 
+  spflashtool6 = spflashtoolPackages.spflashtool6;
 
   spglib = callPackage ../development/libraries/spglib {
     inherit (llvmPackages) openmp;
