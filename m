From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] satochip-utils: init at 0.4.1
Date: Fri, 04 Sep 2026 01:51:08 +0000
Message-ID: <559720.patch.11247584eca2@nixpkgs.nixlore.dev>
In-Reply-To: <559720@nixpkgs.nixlore.dev>
References: <559720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559720/commits/11247584eca2cd5839a459e8ebd690640f1a64b4
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satochip-utils/package.nix | 87 ++++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/sa/satochip-utils/package.nix

diff --git a/pkgs/by-name/sa/satochip-utils/package.nix b/pkgs/by-name/sa/satochip-utils/package.nix
new file mode 100644
index 000000000000..19e8a325c4b7
--- /dev/null
+++ b/pkgs/by-name/sa/satochip-utils/package.nix
@@ -0,0 +1,87 @@
+{
+  copyDesktopItems,
+  fetchFromGitHub,
+  imagemagick,
+  lib,
+  makeDesktopItem,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "satochip-utils";
+  version = "0.4.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Toporin";
+    repo = "Satochip-Utils";
+    tag = "v${version}";
+    hash = "sha256-/Qx9bETVOzGljXJSFAY1iUc1OoEtcNU3rKIhOD0ZDKY=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    cbor2
+    customtkinter
+    mnemonic
+    ndeflib
+    pillow
+    pycryptotools
+    pyqrcode
+    pysatochip
+    pyscard
+    tkinter
+  ];
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    imagemagick
+  ];
+
+  pythonRelaxDeps = [
+    "mnemonic"
+    "pillow"
+    "pycryptotools"
+    "pysatochip"
+    "pyscard"
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "satochip-utils";
+      desktopName = "Satochip Utils";
+      comment = "GUI tool to configure your Satochip/Satodime/Seedkeeper card";
+      exec = "satochip-utils";
+      icon = "satochip-utils";
+      categories = [ "Utility" ];
+      terminal = false;
+    })
+  ];
+
+  postInstall = ''
+    mkdir -p $out/lib/satochip-utils
+    cp -r * $out/lib/satochip-utils/
+
+    mkdir -p $out/bin
+    makeWrapper ${python3Packages.python.interpreter} $out/bin/satochip-utils \
+      --set PYTHONPATH "$out/lib/satochip-utils:$PYTHONPATH" \
+      --add-flags "-m satochip_utils"
+
+    for size in 16 32 48 64 128 256; do
+      dir=$out/share/icons/hicolor/''${size}x''${size}/apps
+      mkdir -p $dir
+      convert satochip_utils.png -resize ''${size}x''${size} $dir/satochip-utils.png
+    done
+  '';
+
+  meta = {
+    description = "GUI tool to configure your Satochip/Satodime/Seedkeeper card";
+    homepage = "https://github.com/Toporin/Satochip-Utils";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.eymeric ];
+  };
+}
