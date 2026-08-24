From: "Ivan Sosnov" <ivanmsosnov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] finetune: init at 1.9.0
Date: Mon, 24 Aug 2026 12:39:11 +0000
Message-ID: <556056.patch.c742ec70c849@nixpkgs.nixlore.dev>
In-Reply-To: <556056@nixpkgs.nixlore.dev>
References: <556056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556056/commits/c742ec70c849553b04aba6b3e53496c08d8ffb02
X-GitHub-Login: dinckelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/finetune/package.nix | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/fi/finetune/package.nix

diff --git a/pkgs/by-name/fi/finetune/package.nix b/pkgs/by-name/fi/finetune/package.nix
new file mode 100644
index 000000000000..9ee92b93b3c6
--- /dev/null
+++ b/pkgs/by-name/fi/finetune/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  _7zz,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "finetune";
+  version = "1.9.0";
+
+  src = fetchurl {
+    name = "FineTune.dmg";
+    url = "https://github.com/ronitsingh10/FineTune/releases/download/v${finalAttrs.version}/FineTune.dmg";
+    hash = "sha256-K4r5PA8b4YcNSQ/+Pope8uF7yDv0jPxbS4N5GGHN8i4=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ _7zz ];
+
+  sourceRoot = "FineTune.app";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -R . "$out/Applications/FineTune.app"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Per-app volume control, multi-device output, audio routing, and 10-band EQ";
+    homepage = "https://github.com/ronitsingh10/FineTune";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      dinckelman
+    ];
+    platforms = [
+      "aarch64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
