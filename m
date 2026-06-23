From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gyroflow-bin: init at 1.6.3
Date: Tue, 23 Jun 2026 17:12:12 +0000
Message-ID: <534667.patch.1466acd59224@nixpkgs.nixlore.dev>
In-Reply-To: <534667@nixpkgs.nixlore.dev>
References: <534667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534667/commits/1466acd592243f948c7b8aa53cbfd64de0eaffda
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gy/gyroflow-bin/package.nix | 49 ++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/gy/gyroflow-bin/package.nix

diff --git a/pkgs/by-name/gy/gyroflow-bin/package.nix b/pkgs/by-name/gy/gyroflow-bin/package.nix
new file mode 100644
index 000000000000..5b4736bb35ad
--- /dev/null
+++ b/pkgs/by-name/gy/gyroflow-bin/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  _7zz,
+  makeWrapper,
+  gyroflow,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "gyroflow-bin";
+  version = "1.6.3";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://github.com/gyroflow/gyroflow/releases/download/v${finalAttrs.version}/Gyroflow-mac-universal.dmg";
+    hash = "sha256-++Jnk8Y58UENiZXeutGIchWHEIy2p0Ik6Hn3nku4ocA=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    _7zz
+    makeWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r "Gyroflow v${finalAttrs.version}/Gyroflow.app" $out/Applications/
+
+    makeWrapper $out/Applications/Gyroflow.app/Contents/MacOS/gyroflow $out/bin/gyroflow
+
+    runHook postInstall
+  '';
+
+  meta = gyroflow.meta // {
+    description = "Advanced gyro-based video stabilization tool (pre-built macOS binary)";
+    maintainers = with lib.maintainers; [ Br1ght0ne ];
+    mainProgram = "gyroflow";
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+
+  passthru.updateScript = nix-update-script { };
+})
