From: "Leonard Pfeiffer" <link@l-pf.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] digilent-adept: init at 2.30.1
Date: Sat, 29 Aug 2026 18:35:01 +0000
Message-ID: <557780.patch.89d823e81ea5@nixpkgs.nixlore.dev>
In-Reply-To: <557780@nixpkgs.nixlore.dev>
References: <557780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557780/commits/89d823e81ea5bb05f3ce89d6f065be6ba695721e
X-GitHub-Login: iJustLeyxo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/digilent-adept/package.nix | 93 ++++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/di/digilent-adept/package.nix

diff --git a/pkgs/by-name/di/digilent-adept/package.nix b/pkgs/by-name/di/digilent-adept/package.nix
new file mode 100644
index 000000000000..ab217b308b26
--- /dev/null
+++ b/pkgs/by-name/di/digilent-adept/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+
+  autoPatchelfHook,
+  requireFile,
+
+  avahi,
+  libusb1,
+  openssl,
+}:
+let
+  version = "2.30.1";
+  url-base = "https://files.digilent.com/Software/Adept2%20Runtime";
+
+  srcs = {
+    x86_64-linux = requireFile rec {
+      name = "digilent.adept.runtime_${version}_amd64.deb";
+      url = "${url-base}/${version}/${name}";
+      hash = "sha256-5eUdJkDC/zTvO0NvO983g4EgsVFg1z37q4LpB3O2s3I=";
+    };
+
+    aarch64-linux = requireFile rec {
+      name = "digilent.adept.runtime_${version}_arm64.deb";
+      url = "${url-base}/${version}/${name}";
+      hash = "sha256-jNRg4/vK+4ttctztRO3Mm6aOpy/+a7pJ4N+q1xugc5I=";
+    };
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "digilent-adept";
+  inherit version;
+  __structuredAttrs = true;
+
+  src =
+    srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    avahi
+    libusb1
+    openssl
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    ar x "$src"
+    tar -xf data.tar.gz
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out"/{bin,etc,lib/udev/rules.d,share}
+
+    cp usr/lib/udev/dftdrvdtch "$out/bin/"
+    cp -r usr/lib/digilent/adept/. "$out/lib/"
+    cp -r usr/share/. "$out/share/"
+
+    cat > "$out/etc/digilent-adept.conf" << EOF
+    DigilentPath=$out/share/digilent
+    DigilentDataPath=$out/share/digilent/adept/data
+    EOF
+
+    cat > "$out/lib/udev/rules.d/52-digilent-usb.rules" << EOF
+    ATTR{idVendor}=="1443", MODE:="666"
+    ACTION=="add", ATTR{idVendor}=="0403", ATTR{manufacturer}=="Digilent", MODE:="666", RUN+="$out/bin/dftdrvdtch %s{busnum} %s{devnum}"
+    EOF
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Communicate with Digilent system boards";
+    downloadPage = "https://digilent.com/shop/software/digilent-adept/download";
+    homepage = "https://digilent.com/reference/software/adept/start";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ iJustLeyxo ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
