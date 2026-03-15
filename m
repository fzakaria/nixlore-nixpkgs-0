From: "Aarav Gupta" <aarav@spikonado.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] depthai-data: init at 3.5.0
Date: Sun, 15 Mar 2026 21:17:14 +0000
Message-ID: <500215.patch.19a4f3ba3576@nixpkgs.nixlore.dev>
In-Reply-To: <500215@nixpkgs.nixlore.dev>
References: <500215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500215/commits/19a4f3ba35766884715348c9817cb1ab492fbc2c
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/depthai-data/package.nix | 41 ++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/de/depthai-data/package.nix

diff --git a/pkgs/by-name/de/depthai-data/package.nix b/pkgs/by-name/de/depthai-data/package.nix
new file mode 100644
index 000000000000..fc6377492fec
--- /dev/null
+++ b/pkgs/by-name/de/depthai-data/package.nix
@@ -0,0 +1,41 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "depthai-data";
+  version = "3.5.0";
+
+  src = fetchFromGitHub {
+    owner = "amronos";
+    repo = "depthai-data";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+Wkj+e8TTrn4EjDU36R91F71XbyaNArIOJpnEY9D418=";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/share/resources
+    cp -r ./data/. $out/share/resources/
+  '';
+
+  meta = {
+    description = " DepthAI camera calibration and neural network data files used by depthai-core";
+    homepage = "https://github.com/Amronos/depthai-data";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      amronos
+    ];
+  };
+})
