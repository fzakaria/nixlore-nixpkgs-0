From: "Evans Castonguay" <8137725+evanscastonguay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] omac: init at 1.4.7
Date: Sun, 27 Sep 2026 17:12:13 +0000
Message-ID: <567564.patch.d5a9d3c5e3db@nixpkgs.nixlore.dev>
In-Reply-To: <567564@nixpkgs.nixlore.dev>
References: <567564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567564/commits/d5a9d3c5e3dbca090c0d2b736650691ed85dcda9
X-GitHub-Login: evanscastonguay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keyboard-driven tiling window manager for macOS.
https://github.com/evanscastonguay/omac/releases/tag/v1.4.7

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/om/omac/package.nix | 60 ++++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/om/omac/package.nix

diff --git a/pkgs/by-name/om/omac/package.nix b/pkgs/by-name/om/omac/package.nix
new file mode 100644
index 000000000000..a9a039b0e1f5
--- /dev/null
+++ b/pkgs/by-name/om/omac/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "omac";
+  version = "1.4.7";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # fetchurl rather than fetchzip: the hash is then the one the release publishes
+  # in Omac-arm64.zip.sha256. The asset has the same name in every release.
+  src = fetchurl {
+    url = "https://github.com/evanscastonguay/omac/releases/download/v${finalAttrs.version}/Omac-arm64.zip";
+    hash = "sha256-oGSu7n8T8KIyB7EZoFAywc0BAPkVzrbOeX4Dhu3h2S4=";
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  # The archive holds Omac-<version>-arm64/ next to a __MACOSX/ folder of
+  # AppleDouble files, which carry only com.apple.provenance.
+  sourceRoot = "Omac-${finalAttrs.version}-arm64";
+
+  # The bundle is installed byte for byte. It is signed with a Developer ID, and
+  # macOS ties the Accessibility permission a window manager needs to that
+  # signature: stripping or patching anything inside would break the seal.
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications" "$out/bin"
+    cp -R Omac.app "$out/Applications/"
+    ln -s "$out/Applications/Omac.app/Contents/Helpers/omac" "$out/bin/omac"
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Keyboard-driven tiling window manager for macOS with Omarchy's keybindings";
+    homepage = "https://github.com/evanscastonguay/omac";
+    changelog = "https://github.com/evanscastonguay/omac/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = [ lib.maintainers.evanscastonguay ];
+    platforms = [ "aarch64-darwin" ];
+    mainProgram = "omac";
+  };
+})
