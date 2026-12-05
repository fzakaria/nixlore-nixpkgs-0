From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu-e2k: init at 1.2
Date: Sat, 05 Dec 2026 19:25:55 +0000
Message-ID: <598066.patch.62456ed9cdf1@nixpkgs.nixlore.dev>
In-Reply-To: <598066@nixpkgs.nixlore.dev>
References: <598066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598066/commits/62456ed9cdf1c2d0adf46db2d180edfbeda2138f
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qe/qemu-e2k/package.nix | 55 ++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/qe/qemu-e2k/package.nix

diff --git a/pkgs/by-name/qe/qemu-e2k/package.nix b/pkgs/by-name/qe/qemu-e2k/package.nix
new file mode 100644
index 000000000000..9ae6871c60cc
--- /dev/null
+++ b/pkgs/by-name/qe/qemu-e2k/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  qemu,
+  git,
+  meson,
+  cacert,
+  fetchurl,
+}:
+
+(qemu.override {
+  hostCpuTargets = [ "e2k-linux-user" ];
+  userOnly = true;
+}).overrideAttrs
+  (oldAttrs: {
+    pname = "qemu-e2k";
+    version = "1.2";
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    src = fetchurl {
+      url = "https://dev.mcst.ru/downloads/2026-06-17/qemu-e2k.tar.gz";
+      downloadToTemp = true;
+      nativeBuildInputs = [
+        cacert
+        git
+        meson
+      ];
+
+      postFetch = ''
+        mkdir -p "$out"
+        tar -xf "$downloadedFile" --strip-components=1 -C "$out"
+
+        (
+          cd "$out"
+          for prj in subprojects/*.wrap; do
+            meson subprojects download "$(basename "$prj" .wrap)"
+            rm -rf "subprojects/$(basename "$prj" .wrap)/.git"
+          done
+        )
+      '';
+      recursiveHash = true;
+      hash = "sha256-+AMRUpgzCbMYVpqhfEZCKJfESUe2X3DUq0Dru6ba58U=";
+    };
+
+    passthru = { };
+
+    meta = {
+      inherit (oldAttrs.meta) license platforms;
+      homepage = "https://git.openelbrus.ru/mcst/qemu/";
+      description = "QEMU mirror with patches for Elbrus architecture support";
+      maintainers = with lib.maintainers; [ highghlow ];
+      mainProgram = "qemu-e2k";
+    };
+  })
