From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ariang-native: init at 1.3.14
Date: Fri, 11 Sep 2026 17:58:46 +0000
Message-ID: <562354.patch.50beab5ec1c8@nixpkgs.nixlore.dev>
In-Reply-To: <562354@nixpkgs.nixlore.dev>
References: <562354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562354/commits/50beab5ec1c89400edd9cc9d8719744ac473ff91
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mayswind/AriaNg-Native/releases/tag/1.3.14
---
 pkgs/by-name/ar/ariang-native/package.nix | 76 +++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/ar/ariang-native/package.nix

diff --git a/pkgs/by-name/ar/ariang-native/package.nix b/pkgs/by-name/ar/ariang-native/package.nix
new file mode 100644
index 000000000000..e7adececbf9a
--- /dev/null
+++ b/pkgs/by-name/ar/ariang-native/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  copyDesktopItems,
+  icoutils,
+  makeWrapper,
+  makeDesktopItem,
+  electron,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "ariang-native";
+  version = "1.3.14";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mayswind";
+    repo = "AriaNg-Native";
+    tag = finalAttrs.version;
+    hash = "sha256-ByQPAZVQEqqjD7th0wq06NdOsAR7YchWpV3LHu4QzTk=";
+  };
+
+  dontNpmBuild = true;
+  npmDepsFetcherVersion = 2;
+  npmDepsHash = "sha256-mTu/QcsPq7YoUSuKtS34P+y38oIoB3zyuDL9ELQDoBQ=";
+  npmFlags = [ "--ignore-scripts" ];
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    icoutils
+    makeWrapper
+  ];
+
+  desktopItems = with finalAttrs; [
+    (makeDesktopItem {
+      name = pname;
+      desktopName = "AriaNg Native";
+      genericName = meta.description;
+      comment = meta.description;
+      icon = pname;
+      exec = "${pname} %U";
+      mimeTypes = [ "x-scheme-handler/magnet" ];
+      categories = [ "Network" ];
+      startupWMClass = pname;
+    })
+  ];
+
+  postInstall = with finalAttrs; ''
+    # Create desktop icons
+    icotool -x assets/AriaNg.ico
+    ls *.png | sort -V | while read -r file; do
+      size=$(echo "$file" | awk -F '_' '{print $3}' | cut -d 'x' -f 1)
+      mkdir -p "$out/share/icons/hicolor/''${size}x''${size}/apps"
+      mv "$file" "$out/share/icons/hicolor/''${size}x''${size}/apps/${pname}.png"
+    done
+
+    makeWrapper ${lib.getExe electron} $out/bin/${pname} \
+      --inherit-argv0 \
+      --add-flags "$out/lib/node_modules/${pname}"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Aria2 desktop frontend based on AriaNg with additional desktop features";
+    homepage = "https://github.com/mayswind/AriaNg-Native";
+    changelog = "https://github.com/mayswind/AriaNg-Native/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ProxyVT ];
+    mainProgram = finalAttrs.pname;
+    platforms = lib.platforms.linux;
+  };
+})
