From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] satochip-utils: init at 0.4.0-beta
Date: Wed, 15 Apr 2026 13:18:00 +0000
Message-ID: <510300.patch.bc78d433c1e0@nixpkgs.nixlore.dev>
In-Reply-To: <510300@nixpkgs.nixlore.dev>
References: <510300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510300/commits/bc78d433c1e090921bd2211132147a437889665d
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satochip-utils/package.nix | 82 ++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/sa/satochip-utils/package.nix

diff --git a/pkgs/by-name/sa/satochip-utils/package.nix b/pkgs/by-name/sa/satochip-utils/package.nix
new file mode 100644
index 000000000000..f5d270be184f
--- /dev/null
+++ b/pkgs/by-name/sa/satochip-utils/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  fetchFromGitHub,
+  copyDesktopItems,
+  makeDesktopItem,
+  makeBinaryWrapper,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "satochip-utils";
+  version = "0.4.0-beta";
+  format = "other";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Toporin";
+    repo = "Satochip-Utils";
+    tag = "v${version}";
+    hash = "sha256-QOnW06sfSPN7tgsAfJYySpY4/+53x1hmxFJK/9s9Jhc=";
+  };
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeBinaryWrapper
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    cbor2
+    customtkinter
+    mnemonic
+    pillow
+    pycryptotools
+    pyperclip
+    pyqrcode
+    pysatochip
+    pyscard
+    tkinter
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -d $out/lib/satochip-utils
+    cp -r . $out/lib/satochip-utils/
+
+    makeBinaryWrapper ${python3.interpreter} $out/bin/satochip-utils \
+      --set PYTHONPATH "$PYTHONPATH:$out/lib/satochip-utils" \
+      --add-flags "$out/lib/satochip-utils/satochip_utils.py"
+
+    install -Dm644 satochip_utils.png $out/share/icons/hicolor/128x128/apps/satochip-utils.png
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      exec = pname;
+      icon = pname;
+      desktopName = "Satochip Utils";
+      comment = "Configure your Satochip, Satodime or Seedkeeper hardware wallet card";
+      categories = [
+        "Finance"
+        "Security"
+        "Utility"
+      ];
+    })
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "GUI tool to configure Satochip, Satodime and Seedkeeper hardware wallet cards";
+    homepage = "https://satochip.io/satochip-utils/";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ stargate01 ];
+    mainProgram = "satochip-utils";
+  };
+}
