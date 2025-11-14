From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auburn-sounds-couture: init at 1.9.1
Date: Fri, 14 Nov 2025 06:06:37 +0000
Message-ID: <461479.patch.7c82a6a1f677@nixpkgs.nixlore.dev>
In-Reply-To: <461479@nixpkgs.nixlore.dev>
References: <461479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461479/commits/7c82a6a1f677912c0ed93e877dae5c74176d08d3
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../au/auburn-sounds-couture/package.nix      | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/au/auburn-sounds-couture/package.nix

diff --git a/pkgs/by-name/au/auburn-sounds-couture/package.nix b/pkgs/by-name/au/auburn-sounds-couture/package.nix
new file mode 100644
index 000000000000..727fe52b5c38
--- /dev/null
+++ b/pkgs/by-name/au/auburn-sounds-couture/package.nix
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
+  name = "auburn-sounds-couture";
+  version = "1.9.1";
+
+  src = fetchzip {
+    url = "https://www.auburnsounds.com/downloads/Couture-FREE-${finalAttrs.version}.zip";
+    hash = "sha256-xRXZ5WNkbf3+T7LrY02+WEVxdfqV7/v5GCxj2zPkxXk=";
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
+        cp -r "Linux-64b-${lib.toUpper format}-FREE/Auburn Sounds Couture.${format}" $out/lib/${format}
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
+    description = "Level-independent Dynamics Processor";
+    homepage = "https://www.auburnsounds.com/products/Couture.html";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.mrtnvgr ];
+  };
+})
