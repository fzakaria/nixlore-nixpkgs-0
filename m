From: "Hendrik Sokolowski" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solidtime-desktop: init at 0.0.42
Date: Sun, 28 Dec 2025 15:09:25 +0000
Message-ID: <474818.patch.ea0ef2c732f6@nixpkgs.nixlore.dev>
In-Reply-To: <474818@nixpkgs.nixlore.dev>
References: <474818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474818/commits/ea0ef2c732f667a03a57a073134c9b2c9a677e57
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
Co-authored-by: Angel J <78835633+Iamanaws@users.noreply.github.com>
Co-authored-by: Jhonas Wernery <jwernery@edgecast.io>
(cherry picked from commit 036b6bcfb0e623d21b8e771301fd56a707cf4dc5)
---
 pkgs/by-name/so/solidtime-desktop/package.nix | 67 +++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/so/solidtime-desktop/package.nix

diff --git a/pkgs/by-name/so/solidtime-desktop/package.nix b/pkgs/by-name/so/solidtime-desktop/package.nix
new file mode 100644
index 000000000000..5871d7ad6373
--- /dev/null
+++ b/pkgs/by-name/so/solidtime-desktop/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  buildNpmPackage,
+  fetchFromGitHub,
+  copyDesktopItems,
+  makeDesktopItem,
+  makeWrapper,
+  electron,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "solidtime-desktop";
+  version = "0.0.42";
+
+  src = fetchFromGitHub {
+    owner = "solidtime-io";
+    repo = "solidtime-desktop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ve8hT+Gja2HawJ9G6aELxserOfTK7dRNnfdHpY3WUDU=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    copyDesktopItems
+  ];
+
+  npmDepsHash = "sha256-y4bO2Rcr+JXkS+q1EbSjg3nNd3GCrB8A+t9ePJsE2L4=";
+
+  makeCacheWritable = true;
+
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+
+  postInstall = ''
+    mkdir -p $out/share/icons/hicolor/1024x1024
+    cp -a build/icon.png $out/share/icons/hicolor/1024x1024/solidtime-desktop.png
+    cp -a . $out/share/solidtime-desktop
+
+    makeWrapper ${lib.getExe electron} $out/bin/solidtime-desktop \
+      --add-flags $out/share/solidtime-desktop
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "solidtime-desktop";
+      exec = "solidtime-desktop %U";
+      icon = "solidtime-desktop";
+      desktopName = "Solidtime Desktop";
+      comment = finalAttrs.meta.description;
+      categories = [ "Utility" ];
+      mimeTypes = [ "x-scheme-handler/solidtime" ];
+      terminal = false;
+    })
+  ];
+
+  meta = {
+    description = "Modern open-source time-tracking app";
+    homepage = "https://github.com/solidtime-io/solidtime-desktop";
+    changelog = "https://github.com/solidtime-io/solidtime-desktop/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "solidtime-desktop";
+    maintainers = with lib.maintainers; [ hensoko ];
+    platforms = lib.platforms.linux;
+  };
+})
