From: "Myzel394" <myzel394.xyllian@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliprelay: init at 0.7.2
Date: Fri, 10 Apr 2026 19:34:42 +0000
Message-ID: <508723.patch.5ebd18cb2953@nixpkgs.nixlore.dev>
In-Reply-To: <508723@nixpkgs.nixlore.dev>
References: <508723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508723/commits/5ebd18cb2953a01302f756c6a7b304108eafe9d4
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cliprelay/package.nix | 51 +++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/cl/cliprelay/package.nix

diff --git a/pkgs/by-name/cl/cliprelay/package.nix b/pkgs/by-name/cl/cliprelay/package.nix
new file mode 100644
index 000000000000..60dbde1f712d
--- /dev/null
+++ b/pkgs/by-name/cl/cliprelay/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  _7zz,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "cliprelay";
+  version = "0.7.2";
+
+  src = fetchurl {
+    url = "https://github.com/geekflyer/cliprelay/releases/download/mac%2Fv${finalAttrs.version}/ClipRelay-${finalAttrs.version}.dmg";
+    hash = "sha256-BMSYGngSou0ncl+jV2V+y/eCS7W2NV/PQOZ8qaGOCy4=";
+  };
+
+  nativeBuildInputs = [ _7zz ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  sourceRoot = "ClipRelay";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r ClipRelay.app $out/Applications
+
+    runHook postInstall
+  '';
+
+  dontBuild = true;
+  dontFixup = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex=mac/v(.+)"
+    ];
+  };
+
+  meta = {
+    description = "Seamless clipboard sharing between Android and Mac";
+    homepage = "https://cliprelay.org/";
+    changelog = "https://github.com/geekflyer/cliprelay/releases/tag/v${finalAttrs.version}";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = [ "aarch64-darwin" ];
+    maintainers = with lib.maintainers; [ myzel394 ];
+  };
+})
