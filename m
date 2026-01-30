From: "mreichardt95" <mreichardt95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] awakened-poe-trade: init at 3.27.106
Date: Fri, 30 Jan 2026 23:47:02 +0000
Message-ID: <485503.patch.4208aeb11556@nixpkgs.nixlore.dev>
In-Reply-To: <485503@nixpkgs.nixlore.dev>
References: <485503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485503/commits/4208aeb11556e8e402139061be3899edde9360b3
X-GitHub-Login: mreichardt95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/aw/awakened-poe-trade/package.nix | 74 +++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/aw/awakened-poe-trade/package.nix

diff --git a/pkgs/by-name/aw/awakened-poe-trade/package.nix b/pkgs/by-name/aw/awakened-poe-trade/package.nix
new file mode 100644
index 000000000000..fcc8d734b5f3
--- /dev/null
+++ b/pkgs/by-name/aw/awakened-poe-trade/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  fetchurl,
+  stdenv,
+  appimageTools,
+  makeWrapper,
+  electron,
+  libxtst,
+  libxt,
+
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "awakened-poe-trade";
+  version = "3.27.106";
+
+  src = fetchurl {
+    url = "https://github.com/SnosMe/awakened-poe-trade/releases/download/v${finalAttrs.version}/Awakened-PoE-Trade-${finalAttrs.version}.AppImage";
+    hash = "sha256-8L5Szn0KYfUMaTe+yyhJV1YZspmJCSlXSHXLPoiRhjE=";
+  };
+
+  passthru = {
+    appImageContents = appimageTools.extractType2 {
+      inherit (finalAttrs) pname src version;
+    };
+
+    updateScript = nix-update-script { };
+  };
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin $out/share/awakened-poe-trade $out/share/applications
+
+    cp -a ${finalAttrs.passthru.appImageContents}/{locales,resources} $out/share/awakened-poe-trade
+    cp -a ${finalAttrs.passthru.appImageContents}/awakened-poe-trade.desktop $out/share/applications/
+    cp -a ${finalAttrs.passthru.appImageContents}/usr/share/icons $out/share
+
+    substituteInPlace $out/share/applications/awakened-poe-trade.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=awakened-poe-trade'
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    makeWrapper ${lib.getExe electron} $out/bin/awakened-poe-trade \
+      --add-flags $out/share/awakened-poe-trade/resources/app.asar \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          libxtst
+          libxt
+        ]
+      }"
+  '';
+
+  meta = {
+    description = "Path of Exile trading app for price checking";
+    homepage = "https://github.com/SnosMe/awakened-poe-trade";
+    changelog = "https://github.com/SnosMe/awakened-poe-trade/releases/tag/v${finalAttrs.version}";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      mreichardt95
+    ];
+    platforms = with lib.platforms; linux;
+    mainProgram = "awakened-poe-trade";
+  };
+})
