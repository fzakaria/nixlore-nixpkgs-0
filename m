From: "IOKernel" <blackhole@cryptik.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wallos: init at 4.9.5
Date: Sat, 13 Jun 2026 19:31:20 +0000
Message-ID: <531454.patch.3edbc8e0acc2@nixpkgs.nixlore.dev>
In-Reply-To: <531454@nixpkgs.nixlore.dev>
References: <531454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531454/commits/3edbc8e0acc2796f3f15807adb9da41fa9c8b0e7
X-GitHub-Login: IOKernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wallos/package.nix | 83 ++++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/wa/wallos/package.nix

diff --git a/pkgs/by-name/wa/wallos/package.nix b/pkgs/by-name/wa/wallos/package.nix
new file mode 100644
index 000000000000..d987f6b50e8c
--- /dev/null
+++ b/pkgs/by-name/wa/wallos/package.nix
@@ -0,0 +1,83 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenvNoCC,
+  nix-update-script,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "wallos";
+  version = "4.9.5";
+
+  src = fetchFromGitHub {
+    owner = "ellite";
+    repo = "Wallos";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-+jgh6krf243+7pRv9qmSLq3vQJSckdjA2DvCJR61KKM=";
+  };
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/wallos
+    cp -r ./. $out/share/wallos/
+
+    # Remove files that should not be served or are Docker-specific.
+    rm -f $out/share/wallos/Dockerfile
+    rm -f $out/share/wallos/docker-compose.yaml
+    rm -f $out/share/wallos/.dockerignore
+    rm -f $out/share/wallos/startup.sh
+    rm -f $out/share/wallos/cronjobs
+    rm -f $out/share/wallos/nginx.conf
+    rm -f $out/share/wallos/nginx.default.conf
+    rm -f $out/share/wallos/.gitignore
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+
+    tests = {
+
+      required-files = stdenvNoCC.mkDerivation {
+        pname = "${finalAttrs.pname}-required-files-test";
+        inherit (finalAttrs) version;
+        dontUnpack = true;
+        dontConfigure = true;
+        dontBuild = true;
+        installPhase = ''
+          runHook preInstall
+
+          test -f ${finalAttrs.finalPackage}/share/wallos/index.php
+          test -f ${finalAttrs.finalPackage}/share/wallos/health.php
+          test -f ${finalAttrs.finalPackage}/share/wallos/endpoints/db/migrate.php
+          test -f ${finalAttrs.finalPackage}/share/wallos/endpoints/cronjobs/createdatabase.php
+          test -d ${finalAttrs.finalPackage}/share/wallos/images/uploads
+          test -d ${finalAttrs.finalPackage}/share/wallos/.tmp
+
+          mkdir -p $out
+          touch $out/success
+
+          runHook postInstall
+        '';
+      };
+    };
+  };
+
+  meta = {
+    description = "Open-source personal subscription tracker";
+    homepage = "https://github.com/ellite/Wallos";
+    changelog = "https://github.com/ellite/Wallos/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      iokernel
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
