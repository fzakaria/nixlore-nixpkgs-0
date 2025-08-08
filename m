From: "Rajas Paranjpe" <52586855+ChocolateLoverRaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] munbyn-itpp941-cups: init
Date: Fri, 08 Aug 2025 00:12:49 +0000
Message-ID: <431890.patch.7a0ead4b94ec@nixpkgs.nixlore.dev>
In-Reply-To: <431890@nixpkgs.nixlore.dev>
References: <431890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431890/commits/7a0ead4b94ecf5dd4ddeaf06089af82e2596300f
X-GitHub-Login: ChocolateLoverRaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mu/munbyn-itpp941-cups/package.nix        | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/mu/munbyn-itpp941-cups/package.nix

diff --git a/pkgs/by-name/mu/munbyn-itpp941-cups/package.nix b/pkgs/by-name/mu/munbyn-itpp941-cups/package.nix
new file mode 100644
index 000000000000..8e6335c5a8d0
--- /dev/null
+++ b/pkgs/by-name/mu/munbyn-itpp941-cups/package.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  fetchurl,
+  lib,
+  autoPatchelfHook,
+  cups,
+}:
+
+stdenv.mkDerivation {
+  pname = "munbyn-itpp941-cups";
+  # This was the first file packaged for NixOS, I'm not sure what the actual driver version is.
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "https://filedn.com/lN6To1twXYMYeSDMQm2JQWV/ITPP941/01-Driver/Munbyn_Driver_Ubuntu_Install.run";
+    hash = "sha256-qibdUgT0VOWnW7bMSriI89hrRYigjL+jTgr+2vp/6j0=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [ cups ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    tail +9 $src > src.tar.gz
+    tar zxf src.tar.gz
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/cups/filter/Munbyn/Filter
+    cp -rf Munbyn_Driver_Ubuntu/Munbyn/Filter/rastertolabel $out/lib/cups/filter/Munbyn/Filter
+
+    mkdir -p $out/share/cups/model
+    cp Munbyn_Driver_Ubuntu/Munbyn/PPDs/Munbyn_Label_Printer.ppd $out/share/cups/model
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "CUPS Linux drivers for MUNBYN ITPP941 Label Printer (203 DPI version)";
+    downloadPage = "https://munbyn.com/products/thermal-shipping-label-printer";
+    homepage = "https://munbyn.com/products/thermal-shipping-label-printer";
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ChocolateLoverRaj ];
+    license = licenses.unfree;
+  };
+}
