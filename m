From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] harper-desktop: init at 2.6.0
Date: Sun, 26 Jul 2026 02:12:12 +0000
Message-ID: <545822.patch.44118e39011f@nixpkgs.nixlore.dev>
In-Reply-To: <545822@nixpkgs.nixlore.dev>
References: <545822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545822/commits/44118e39011f1c78ab58ec35026722ef98dc692a
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the upstream-signed universal macOS app instead of rebuilding the desktop app from source. Keeping the bundle unchanged preserves its Developer ID signature and stable macOS Accessibility identity.

Assisted-by: OpenAI Codex (gpt-5.6-sol)
---
 pkgs/by-name/ha/harper-desktop/package.nix | 57 ++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ha/harper-desktop/package.nix

diff --git a/pkgs/by-name/ha/harper-desktop/package.nix b/pkgs/by-name/ha/harper-desktop/package.nix
new file mode 100644
index 000000000000..2e8c73c5e5d7
--- /dev/null
+++ b/pkgs/by-name/ha/harper-desktop/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "harper-desktop";
+  version = "2.6.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://github.com/Automattic/harper/releases/download/v${finalAttrs.version}/Harper_${finalAttrs.version}_universal.dmg";
+    hash = "sha256-GmLLL+i+b07Hl5I9+n8H2BRp1bdcZJ9sf7/I0lPwqdw=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    undmg
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -R Harper.app "$out/Applications/"
+
+    runHook postInstall
+  '';
+
+  # Preserve upstream's signature and notarization, which are required for
+  # stable macOS Accessibility permissions.
+  dontFixup = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Privacy-first offline grammar checker for macOS";
+    longDescription = ''
+      Harper Desktop provides system-wide grammar checking for macOS.
+      It requires macOS 14 or later.
+      Its built-in automatic updater should be disabled when installed through
+      Nix; update Harper Desktop through Nixpkgs instead.
+    '';
+    homepage = "https://writewithharper.com/desktop";
+    changelog = "https://github.com/Automattic/harper/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ tyceherrman ];
+    platforms = lib.platforms.darwin;
+  };
+})
