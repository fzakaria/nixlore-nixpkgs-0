From: "Hleb Shauchenka" <me@marleb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] battery-toolkit: init at 1.8
Date: Tue, 02 Dec 2025 21:51:12 +0000
Message-ID: <467283.patch.0e045b23e59f@nixpkgs.nixlore.dev>
In-Reply-To: <467283@nixpkgs.nixlore.dev>
References: <467283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467283/commits/0e045b23e59f0c43b28ffe2da46e1208bfcca395
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/battery-toolkit/package.nix | 39 +++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ba/battery-toolkit/package.nix

diff --git a/pkgs/by-name/ba/battery-toolkit/package.nix b/pkgs/by-name/ba/battery-toolkit/package.nix
new file mode 100644
index 000000000000..3c459bf76217
--- /dev/null
+++ b/pkgs/by-name/ba/battery-toolkit/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "battery-toolkit";
+  version = "1.8";
+
+  src = fetchzip {
+    url = "https://github.com/mhaeuser/Battery-Toolkit/releases/download/${finalAttrs.version}/Battery-Toolkit-${finalAttrs.version}.zip";
+    hash = "sha256-gsEXTE+pM+rsBhTeup7cWcUljY8u0T+ETON7JeA6g1A=";
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    cp -R "Battery Toolkit.app" "$out/Applications/"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Control the platform power state of your Apple Silicon Mac";
+    longDescription = ''
+      Battery Toolkit allows you to control battery charging behavior on Apple Silicon Macs.
+      Features include setting upper and lower charge limits, disabling the power adapter,
+      and manual control over charging state.
+    '';
+    homepage = "https://github.com/mhaeuser/Battery-Toolkit";
+    changelog = "https://github.com/mhaeuser/Battery-Toolkit/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ shgew ];
+    platforms = [ "aarch64-darwin" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
