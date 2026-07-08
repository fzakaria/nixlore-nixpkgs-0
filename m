From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitty-bin: init at 0.47.4
Date: Wed, 08 Jul 2026 20:33:33 +0000
Message-ID: <539710.patch.542f97ad56b8@nixpkgs.nixlore.dev>
In-Reply-To: <539710@nixpkgs.nixlore.dev>
References: <539710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539710/commits/542f97ad56b88d6675d39f9de2158d48e0b4134f
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitty-bin/package.nix | 52 +++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ki/kitty-bin/package.nix

diff --git a/pkgs/by-name/ki/kitty-bin/package.nix b/pkgs/by-name/ki/kitty-bin/package.nix
new file mode 100644
index 000000000000..f197b6819f5f
--- /dev/null
+++ b/pkgs/by-name/ki/kitty-bin/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  _7zz,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "kitty-bin";
+  version = "0.47.4";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://github.com/kovidgoyal/kitty/releases/download/v${finalAttrs.version}/kitty-${finalAttrs.version}.dmg";
+    hash = "sha256-tTubGKJ9U61Eol3Wd2/ejEdIe04QOsUNaCrx7o57d+0=";
+  };
+
+  # undmg can't read the APFS dmg; -snld keeps the .app's symlinks intact.
+  nativeBuildInputs = [ _7zz ];
+  sourceRoot = ".";
+  unpackCmd = "7zz x -snld $curSrc";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications" "$out/bin"
+    cp -R kitty.app "$out/Applications/kitty.app"
+    ln -s "$out/Applications/kitty.app/Contents/MacOS/kitty" "$out/bin/kitty"
+    ln -s "$out/Applications/kitty.app/Contents/MacOS/kitten" "$out/bin/kitten"
+
+    runHook postInstall
+  '';
+
+  # leave the signed bundle untouched so its signature stays valid.
+  dontFixup = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/kovidgoyal/kitty";
+    description = "Fast, feature-rich, GPU based terminal emulator (prebuilt signed macOS app)";
+    changelog = "https://github.com/kovidgoyal/kitty/blob/v${finalAttrs.version}/docs/changelog.rst";
+    license = lib.licenses.gpl3Only;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = lib.platforms.darwin;
+    mainProgram = "kitty";
+    maintainers = with lib.maintainers; [ carlossless ];
+  };
+})
