From: "Yaroslav Kupriyanov" <152147059+YaroslavKupriyanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kage: init at 1.0.3
Date: Mon, 07 Dec 2026 16:36:54 +0000
Message-ID: <598820.patch.8b18243a568e@nixpkgs.nixlore.dev>
In-Reply-To: <598820@nixpkgs.nixlore.dev>
References: <598820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598820/commits/8b18243a568e0249d0106d44829e5f2e4772cb69
X-GitHub-Login: YaroslavKupriyanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kage/package.nix | 46 ++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ka/kage/package.nix

diff --git a/pkgs/by-name/ka/kage/package.nix b/pkgs/by-name/ka/kage/package.nix
new file mode 100644
index 000000000000..9bd3e731e91a
--- /dev/null
+++ b/pkgs/by-name/ka/kage/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "kage";
+  version = "1.0.3";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://gitlab.com/YKupriyanov/Kage/-/releases/v${finalAttrs.version}/downloads/Kage-macOS.zip";
+    hash = "sha256-drC5Qn/2E4UyaLVv8koOXmy5k4ZSi673RruNGGgh0VY=";
+  };
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true; # Preserve upstream's notarized app bundle signature.
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    unzip -q "$src" -d "$out/Applications"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Native macOS menu bar network stealth and telemetry shield";
+    homepage = "https://gitlab.com/YKupriyanov/Kage";
+    changelog = "https://gitlab.com/YKupriyanov/Kage/-/releases/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ YaroslavKupriyanov ];
+    platforms = lib.platforms.darwin;
+    mainDarwinApp = "Kage.app";
+  };
+})
