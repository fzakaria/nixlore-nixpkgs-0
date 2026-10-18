From: "dmfrpro" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spflashtool5: init at 5.2228
Date: Sun, 18 Oct 2026 02:27:27 +0000
Message-ID: <575466.patch.ff5a60d25917@nixpkgs.nixlore.dev>
In-Reply-To: <575466@nixpkgs.nixlore.dev>
References: <575466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575466/commits/ff5a60d259178b0eb2d5706597174e2d407ea634
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Kimi:K3 [Kimi Code]
---
 pkgs/tools/misc/spflashtool/common.nix        |  87 +++++++++
 pkgs/tools/misc/spflashtool/default.nix       |   5 +
 pkgs/tools/misc/spflashtool/r2patch.py        |  85 +++++++++
 .../misc/spflashtool/spflashtool5-patches.py  |  35 ++++
 pkgs/tools/misc/spflashtool/spflashtool5.nix  | 170 ++++++++++++++++++
 pkgs/tools/misc/spflashtool/spflashtool5.png  | Bin 0 -> 47224 bytes
 pkgs/top-level/all-packages.nix               |   5 +
 7 files changed, 387 insertions(+)
 create mode 100644 pkgs/tools/misc/spflashtool/common.nix
 create mode 100644 pkgs/tools/misc/spflashtool/default.nix
 create mode 100644 pkgs/tools/misc/spflashtool/r2patch.py
 create mode 100644 pkgs/tools/misc/spflashtool/spflashtool5-patches.py
 create mode 100644 pkgs/tools/misc/spflashtool/spflashtool5.nix
 create mode 100644 pkgs/tools/misc/spflashtool/spflashtool5.png

diff --git a/pkgs/tools/misc/spflashtool/common.nix b/pkgs/tools/misc/spflashtool/common.nix
new file mode 100644
index 000000000000..7e12eda1cab7
--- /dev/null
+++ b/pkgs/tools/misc/spflashtool/common.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  fetchzip,
+  makeDesktopItem,
+  writeText,
+}:
+
+let
+  description = "Application to flash your MediaTek (MTK) SmartPhone";
+in
+{
+  mkSrc =
+    { version, hash }:
+    fetchzip {
+      url = "https://spflashtools.com/wp-content/uploads/SP_Flash_Tool_v${version}_Linux.zip";
+      inherit hash;
+    };
+
+  mkDesktopItem =
+    major:
+    makeDesktopItem {
+      name = "SP FlashTool ${major}";
+      exec = "spflashtool${major}";
+      icon = "spflashtool${major}";
+      comment = description;
+      desktopName = "SP FlashTool ${major}";
+      genericName = "Mediatek FlashTool V${major}";
+      categories = [
+        "Development"
+        "Engineering"
+        "Utility"
+      ];
+      startupWMClass = "FlashTool";
+    };
+
+  # Upstream option.ini with saner defaults: no welcome page, no update
+  # check, readback entries grouped by scatter sections
+  mkOptionIni =
+    name: overrides:
+    writeText name (
+      lib.generators.toINI { } (
+        lib.recursiveUpdate {
+          Trace = {
+            EnableTrace = true;
+            CleanOlder = 2;
+          };
+          Conn = {
+            Battery = 0;
+            PrintDriverVersion = false;
+          };
+          Language.CurrentLang = 0;
+          Download = {
+            DAChksum = 0;
+            RiskReminder = false;
+            CheckRPMB = false;
+            StorageLifeCycleCheck = true;
+          };
+          DownloadScene = {
+            Format_All_Download = true;
+            Firmware_Upgrade = true;
+            Download_Only = true;
+          };
+          WelcomePage.ShowWelcome = false;
+          CheckUpdate.Update = false;
+          ReadBack.ShowByScatter = true;
+          ModemManager.RunModemManagerCmd = false;
+        } overrides
+      )
+    );
+
+  mkMeta =
+    { major, minor }:
+    {
+      inherit description;
+      longDescription = ''
+        SP Flash Tool for Linux enables users to flash Stock Firmware (ROMs),
+        unbrick bricked devices, upgrade or downgrade their operating system,
+        and perform advanced tasks like memory testing and parameter editing.
+      '';
+      homepage = "https://spflashtools.com/linux/sp-flash-tool-v${major}-${minor}-for-linux";
+      license = lib.licenses.unfree;
+      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+      maintainers = with lib.maintainers; [ dmfrpro ];
+      platforms = [ "x86_64-linux" ];
+      mainProgram = "spflashtool${major}";
+    };
+}
diff --git a/pkgs/tools/misc/spflashtool/default.nix b/pkgs/tools/misc/spflashtool/default.nix
new file mode 100644
index 000000000000..ef6114672ace
--- /dev/null
+++ b/pkgs/tools/misc/spflashtool/default.nix
@@ -0,0 +1,5 @@
+{ callPackage }:
+
+{
+  spflashtool5 = callPackage ./spflashtool5.nix { };
+}
diff --git a/pkgs/tools/misc/spflashtool/r2patch.py b/pkgs/tools/misc/spflashtool/r2patch.py
new file mode 100644
index 000000000000..769da5660fc3
--- /dev/null
+++ b/pkgs/tools/misc/spflashtool/r2patch.py
@@ -0,0 +1,85 @@
+import os
+import sys
+
+import r2pipe
+
+
+class Asm:
+    def __init__(self, *insns):
+        self.insns = insns
+
+
+def asm(*insns):
+    return Asm(*insns)
+
+
+def hx(s):
+    return bytes.fromhex(s)
+
+
+def patch_file(path, hunks):
+    r2 = r2pipe.open(
+        path,
+        flags=[
+            "-N",  # do not load user settings and scripts
+            "-n",  # treat the file as raw binary, offsets are file offsets
+            "-w",  # open read-write
+            "-a",
+            "x86",
+            "-b",
+            "64",
+            "-e",
+            "scr.interactive=false",
+        ],
+    )
+
+    def resolve(value, off):
+        if isinstance(value, Asm):
+            # Assemble at the hunk's file offset, so position-dependent
+            # encodings (e.g. relative branches) come out as in the binary.
+            return b"".join(
+                bytes.fromhex(r2.cmd(f"pa {insn} @ {off}").strip())
+                for insn in value.insns
+            )
+        return value
+
+    resolved = [(off, resolve(old, off), resolve(new, off)) for off, old, new in hunks]
+
+    for off, old, new in resolved:
+        if len(old) != len(new):
+            raise SystemExit(
+                f"{path} @ {off:#x}: length mismatch: {len(old)} != {len(new)}"
+            )
+
+    for off, old, _ in resolved:
+        cur = bytes.fromhex(r2.cmd(f"p8 {len(old)} @ {off}").strip())
+        if cur != old:
+            raise SystemExit(
+                f"{path} @ {off:#x}: expected {old.hex()}, found {cur.hex()}"
+            )
+
+    for off, _, new in resolved:
+        r2.cmd(f"wx {new.hex()} @ {off}")
+
+    for off, _, new in resolved:
+        cur = bytes.fromhex(r2.cmd(f"p8 {len(new)} @ {off}").strip())
+        if cur != new:
+            raise SystemExit(
+                f"{path} @ {off:#x}: write of {new.hex()} failed, found {cur.hex()}"
+            )
+
+    r2.quit()
+
+
+def main():
+    if len(sys.argv) != 3:
+        raise SystemExit(f"usage: {sys.argv[0]} <patches-file.py> <directory>")
+    namespace = {"asm": asm, "hx": hx}
+    with open(sys.argv[1]) as f:
+        exec(compile(f.read(), sys.argv[1], "exec"), namespace)
+    for relpath, hunks in namespace["HUNKS"].items():
+        patch_file(os.path.join(sys.argv[2], relpath), hunks)
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/tools/misc/spflashtool/spflashtool5-patches.py b/pkgs/tools/misc/spflashtool/spflashtool5-patches.py
new file mode 100644
index 000000000000..366342464df8
--- /dev/null
+++ b/pkgs/tools/misc/spflashtool/spflashtool5-patches.py
@@ -0,0 +1,35 @@
+# Binary patches for SP Flash Tool 5, applied by r2patch.py.
+# Offsets are file offsets into the binaries of SP_Flash_Tool_v5.2228_Linux.
+
+HUNKS = {
+    # The UI hardcodes a light table-header tint, greenish alternating rows
+    # and a black-text frame via stylesheets while taking the rest from the
+    # palette. NUL the first byte of each selector string (they sit in
+    # NUL-padded .rodata), so Qt sees an empty string and ignores the rule,
+    # making the widgets follow the palette cleanly.
+    "flash_tool": [
+        (0x15DCB8, b"alternate-background-color", b"\x00lternate-background-color"),
+        (0x15EB78, b"border: 1px solid", b"\x00order: 1px solid"),
+        (0x15FE38, b"QHeaderView::section", b"\x00HeaderView::section"),
+    ],
+    # Kernel >= 6.1 (commit 66aad7d8d3ec) returns EOPNOTSUPP for
+    # TIOCSBRK/TIOCCBRK on cdc_acm devices without USB_CDC_CAP_BRK, and
+    # SP Flash Tool treats that ioctl failure as fatal. NOP out the error
+    # branch taken when the ioctl result is nonzero:
+    #
+    #   0x95c6d:  85 c0     test eax, eax
+    #   0x95c6f:  75 40     jne 0x95cb1      <- jumps to the fatal-error path
+    "libflashtoolEx.so": [
+        (0x95C6F, asm("jne 0x95cb1"), asm("nop", "nop")),
+    ],
+    # Same check in the other copy of the library, this time via a flag set
+    # with setne; force it to "success" instead:
+    #
+    #   0x3b751c:  83 7d b8 00         cmp dword [rbp - 0x48], 0
+    #   0x3b7520:  0f 95 c0            setne al    <- nonzero ioctl result flag
+    #   0x3b7523:  84 c0               test al, al
+    #   0x3b7525:  0f 84 99 00 00 00   je 0x3b75c4
+    "libflashtool.v1.so": [
+        (0x3B7520, asm("setne al"), asm("xor al, al", "nop")),
+    ],
+}
diff --git a/pkgs/tools/misc/spflashtool/spflashtool5.nix b/pkgs/tools/misc/spflashtool/spflashtool5.nix
new file mode 100644
index 000000000000..9f48f90c2664
--- /dev/null
+++ b/pkgs/tools/misc/spflashtool/spflashtool5.nix
@@ -0,0 +1,170 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  writeText,
+  autoPatchelfHook,
+  copyDesktopItems,
+  makeWrapper,
+  python3,
+  udevCheckHook,
+  fontconfig,
+  freetype,
+  glib,
+  libxrender,
+  libxext,
+  libx11,
+  libsm,
+  libice,
+  zlib,
+  liberation_ttf,
+}:
+let
+  common = callPackage ./common.nix { };
+
+  major = "5";
+  minor = "2228";
+
+  # SP Flash Tool SIGFPEs on CBDT color-emoji fonts, so we must bundle own one
+  fontconfigConf = writeText "fonts.conf" ''
+    <?xml version="1.0"?>
+    <!DOCTYPE fontconfig SYSTEM "fonts.dtd">
+    <fontconfig>
+      <dir prefix="relative">fonts</dir>
+      <dir>/usr/share/fonts</dir>
+      <dir>/usr/local/share/fonts</dir>
+      <dir prefix="xdg">fonts</dir>
+      <include ignore_missing="yes">${fontconfig.out}/etc/fonts/conf.d</include>
+      <cachedir prefix="xdg">fontconfig</cachedir>
+      <cachedir>/var/cache/fontconfig</cachedir>
+      <rejectfont>
+        <pattern>
+          <patelt name="family">
+            <string>Noto Color Emoji</string>
+          </patelt>
+        </pattern>
+      </rejectfont>
+      <rejectfont>
+        <pattern>
+          <patelt name="family">
+            <string>EmojiOne Color</string>
+          </patelt>
+        </pattern>
+      </rejectfont>
+      <rejectfont>
+        <pattern>
+          <patelt name="family">
+            <string>Twitter Color Emoji</string>
+          </patelt>
+        </pattern>
+      </rejectfont>
+    </fontconfig>
+  '';
+
+  optionIni = common.mkOptionIni "spflashtool5-option.ini" {
+    Trace = {
+      DALogLevel = 2;
+      DALogChannel = 1;
+    };
+    Conn = {
+      Type = 1;
+      DAPreLoader = false;
+      USBHighSpeed = true;
+      SupportAutoDetect = true;
+      Timeout = 3;
+    };
+    Download = {
+      CheckLoadIntegrity = true;
+      CheckLibDAMatch = true;
+    };
+    BLOWN.brom = 0;
+    Efuse = {
+      Encrypt = 0;
+      Jungle = 0;
+    };
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "spflashtool${major}";
+  version = "${major}.${minor}";
+
+  src = common.mkSrc {
+    inherit (finalAttrs) version;
+    hash = "sha256-QZYltrfb7Sp+rmNfqgffKfbvBKlF8q0KhUnUyxaafFI=";
+  };
+
+  desktopItem = common.mkDesktopItem major;
+  desktopItems = [ finalAttrs.desktopItem ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    makeWrapper
+    (python3.withPackages (ps: [ ps.r2pipe ]))
+    udevCheckHook
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  doInstallCheck = true;
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+    fontconfig
+    freetype
+    glib
+    libxrender
+    libxext
+    libx11
+    libsm
+    libice
+    zlib
+  ];
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt
+    cp -r $src $out/opt/spflashtool5
+    chmod -R u+w $out/opt/spflashtool5
+    chmod +x $out/opt/spflashtool5/flash_tool \
+             $out/opt/spflashtool5/bin/assistant
+
+    # Windows-only leftovers
+    rm -r $out/opt/spflashtool5/Driver
+    rm $out/opt/spflashtool5/*.url
+
+    # Optional Qt4 imageformat plugins whose dependencies no longer exist in nixpkgs
+    rm $out/opt/spflashtool5/plugins/imageformats/libq{jpeg,mng,svg,tiff}.so
+
+    python3 ${./r2patch.py} ${./spflashtool5-patches.py} $out/opt/spflashtool5
+
+    install -Dm0644 $src/99-ttyacms.rules \
+      -t $out/lib/udev/rules.d/
+
+    install -Dm0644 ${./spflashtool5.png} \
+      $out/share/icons/hicolor/256x256/apps/spflashtool5.png
+
+    install -Dm0644 ${liberation_ttf}/share/fonts/truetype/*.ttf \
+      -t $out/opt/spflashtool5/fonts/
+
+    install -Dm0644 ${fontconfigConf} \
+      $out/opt/spflashtool5/fonts.conf
+
+    install -Dm0644 ${optionIni} $out/opt/spflashtool5/option.ini
+
+    makeWrapper $out/opt/spflashtool5/flash_tool $out/bin/spflashtool5 \
+      --prefix LD_LIBRARY_PATH : "$out/opt/spflashtool5:$out/opt/spflashtool5/lib" \
+      --set FONTCONFIG_PATH "$out/opt/spflashtool5" \
+      --set QT_PLUGIN_PATH "$out/opt/spflashtool5/plugins" \
+      --set LC_ALL C  # SP Flash Tool aborts on non-C locales
+
+    runHook postInstall
+  '';
+
+  meta = common.mkMeta { inherit major minor; };
+})
diff --git a/pkgs/tools/misc/spflashtool/spflashtool5.png b/pkgs/tools/misc/spflashtool/spflashtool5.png
new file mode 100644
index 0000000000000000000000000000000000000000..1bfc1618bff1bd815d34d2d0221ac87989329089
GIT binary patch
literal 47224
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

literal 0
HcmV?d00001

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5696b74c4b32..02e324e04541 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2766,6 +2766,11 @@ with pkgs;
 
   specup = haskellPackages.specup.bin;
 
+  spflashtoolPackages = recurseIntoAttrs (callPackage ../tools/misc/spflashtool { });
+
+  spflashtool5 = spflashtoolPackages.spflashtool5;
+
+
   spglib = callPackage ../development/libraries/spglib {
     inherit (llvmPackages) openmp;
   };
