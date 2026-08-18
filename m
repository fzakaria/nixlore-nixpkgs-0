From: "paige" <paigely@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stillcolor: init at 1.1
Date: Tue, 18 Aug 2026 09:48:49 +0000
Message-ID: <553856.patch.0596bc563f70@nixpkgs.nixlore.dev>
In-Reply-To: <553856@nixpkgs.nixlore.dev>
References: <553856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553856/commits/0596bc563f70ae83976435d085d4d3fc68276606
X-GitHub-Login: ssalggnikool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stillcolor/package.nix | 45 ++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/st/stillcolor/package.nix

diff --git a/pkgs/by-name/st/stillcolor/package.nix b/pkgs/by-name/st/stillcolor/package.nix
new file mode 100644
index 000000000000..8ab55d0ec2f3
--- /dev/null
+++ b/pkgs/by-name/st/stillcolor/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchzip,
+  stdenvNoCC,
+  unzip,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  pname = "stillcolor";
+  version = "1.1";
+
+  src = fetchzip {
+    url = "https://github.com/aiaf/Stillcolor/releases/download/v${finalAttrs.version}/Stillcolor-v${finalAttrs.version}.zip";
+    hash = "sha256-ojs5EvrH4FVWHV6VXOhQmpfH69Zmy0PGMZnEO751pi8=";
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications/Stillcolor.app
+    cp -R . $out/Applications/Stillcolor.app/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Disable temporal dithering on your Mac with this lightweight menu bar app. Designed for Apple silicon Macs.";
+    downloadPage = "https://github.com/aiaf/Stillcolor/releases";
+    homepage = "https://github.com/aiaf/Stillcolor";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.darwin;
+    mainProgram = "stillcolor";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ paige ];
+  };
+})
