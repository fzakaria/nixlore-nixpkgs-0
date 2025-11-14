From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auburn-sounds-lens: init at 1.3.1
Date: Fri, 14 Nov 2025 05:51:50 +0000
Message-ID: <461473.patch.954d5e24f91f@nixpkgs.nixlore.dev>
In-Reply-To: <461473@nixpkgs.nixlore.dev>
References: <461473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461473/commits/954d5e24f91f9478373cfd8b1ff9428d5be0b02b
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/au/auburn-sounds-lens/package.nix | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/au/auburn-sounds-lens/package.nix

diff --git a/pkgs/by-name/au/auburn-sounds-lens/package.nix b/pkgs/by-name/au/auburn-sounds-lens/package.nix
new file mode 100644
index 000000000000..27cde1efd031
--- /dev/null
+++ b/pkgs/by-name/au/auburn-sounds-lens/package.nix
@@ -0,0 +1,55 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchzip,
+  autoPatchelfHook,
+  libX11,
+  libgcc,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  name = "auburn-sounds-lens";
+  version = "1.3.1";
+
+  src = fetchzip {
+    url = "https://www.auburnsounds.com/downloads/Lens-FREE-${finalAttrs.version}.zip";
+    hash = "sha256-Ozu+9wrDK2S0A2HrW1R/Zt6USGG9qXu0xSc/Xu8OnHs=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [
+    libX11
+    libgcc
+  ];
+
+  installPhase =
+    let
+      mkInstaller = format: ''
+        mkdir -p $out/lib/${format}
+        cp -r "Linux-64b-${lib.toUpper format}-FREE/Auburn Sounds Lens.${format}" $out/lib/${format}
+      '';
+      mkInstallers = formats: lib.concatStringsSep "\n" (map mkInstaller formats);
+    in
+    ''
+      runHook preInstall
+
+      pushd Linux
+        ${mkInstallers [
+          "clap"
+          "lv2"
+          "vst3"
+        ]}
+      popd
+
+      runHook postInstall
+    '';
+
+  meta = {
+    description = "Spectral dynamics processor with unbelievable punch and clarity";
+    homepage = "https://www.auburnsounds.com/products/Lens.html";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.mrtnvgr ];
+  };
+})
