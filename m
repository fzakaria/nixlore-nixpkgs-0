From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubiswitch: init at 0.18
Date: Wed, 18 Mar 2026 11:26:33 +0000
Message-ID: <500994.patch.979150fce920@nixpkgs.nixlore.dev>
In-Reply-To: <500994@nixpkgs.nixlore.dev>
References: <500994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500994/commits/979150fce920e5e656fb705f0a3d4398af86768b
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 pkgs/by-name/yu/yubiswitch/package.nix | 39 ++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/yu/yubiswitch/package.nix

diff --git a/pkgs/by-name/yu/yubiswitch/package.nix b/pkgs/by-name/yu/yubiswitch/package.nix
new file mode 100644
index 000000000000..2132f42e99d2
--- /dev/null
+++ b/pkgs/by-name/yu/yubiswitch/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  _7zz,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "yubiswitch";
+  version = "0.18";
+
+  src = fetchurl {
+    url = "https://github.com/pallotron/yubiswitch/releases/download/v${finalAttrs.version}/yubiswitch_${finalAttrs.version}.dmg";
+    hash = "sha256-ee7l8jj1pJdj+SjMNWcLfHV//G0FG9bdBkNcxUh8Zuk=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ _7zz ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -R yubiswitch.app "$out/Applications"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "macOS status bar application to enable/disable a Yubikey Nano";
+    homepage = "https://github.com/pallotron/yubiswitch";
+    changelog = "https://github.com/pallotron/yubiswitch/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ sheeeng ];
+  };
+})
