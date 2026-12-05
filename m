From: "Kayque Pereira" <114672278+kaypes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] logisim-ita: init at 2.16.2.2
Date: Sat, 05 Dec 2026 16:37:04 +0000
Message-ID: <598009.patch.8742213cb552@nixpkgs.nixlore.dev>
In-Reply-To: <598009@nixpkgs.nixlore.dev>
References: <598009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598009/commits/8742213cb5525db3f8fe4c7edb0ce3670abbe0c3
X-GitHub-Login: kaypes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logisim-ita/package.nix | 66 +++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/lo/logisim-ita/package.nix

diff --git a/pkgs/by-name/lo/logisim-ita/package.nix b/pkgs/by-name/lo/logisim-ita/package.nix
new file mode 100644
index 000000000000..b48b003cbc9a
--- /dev/null
+++ b/pkgs/by-name/lo/logisim-ita/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  jre,
+  makeBinaryWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
+  desktopToDarwinBundle,
+  unzip,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "logisim-ita";
+  version = "2.16.2.2";
+
+  src = fetchurl {
+    url = "https://github.com/Logisim-Ita/Logisim/releases/download/v${finalAttrs.version}/Logisim-ITA.jar";
+    hash = "sha256-nrGq5eh88Mbkr4Rd3gBiQzjG3OJdlFtkgsrQF6psuzQ=";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    copyDesktopItems
+    unzip
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    desktopToDarwinBundle
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "logisim-ita";
+      desktopName = "Logisim ITA";
+      exec = "logisim-ita";
+      icon = "logisim-ita";
+      comment = finalAttrs.meta.description;
+      categories = [ "Education" ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    makeWrapper ${jre}/bin/java "$out/bin/logisim-ita" --add-flags "-jar $src"
+
+    unzip "$src" resources/logisim/img/logisim-icon-128.png
+    install -Dm444 resources/logisim/img/logisim-icon-128.png \
+      "$out/share/icons/hicolor/128x128/apps/logisim-ita.png"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Italian fork of Logisim, a digital logic circuit simulator";
+    homepage = "https://github.com/Logisim-Ita/Logisim";
+    changelog = "https://github.com/Logisim-Ita/Logisim/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    maintainers = with lib.maintainers; [ kaypes ];
+    mainProgram = "logisim-ita";
+    platforms = lib.platforms.unix;
+  };
+})
