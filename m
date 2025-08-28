From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/99] cudaPackages.tests.redists-installed: init
Date: Thu, 28 Aug 2025 00:23:57 +0000
Message-ID: <437723.patch.e8587dbe95cf@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/e8587dbe95cffbc0bab696caaac4a7519a3a7f41
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../packages/tests/redists-installed.nix        | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/packages/tests/redists-installed.nix

diff --git a/pkgs/development/cuda-modules/packages/tests/redists-installed.nix b/pkgs/development/cuda-modules/packages/tests/redists-installed.nix
new file mode 100644
index 000000000000..606a0d166136
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/tests/redists-installed.nix
@@ -0,0 +1,17 @@
+{
+  cudaNamePrefix,
+  cudaPackages,
+  lib,
+  linkFarm,
+}:
+linkFarm "${cudaNamePrefix}-redists-installed" (
+  lib.concatMapAttrs (
+    name: attr:
+    lib.optionalAttrs (attr ? passthru.redistName && attr.meta.available or false) (
+      lib.genAttrs' attr.outputs (output: {
+        name = "${name}-${output}";
+        value = attr.${output};
+      })
+    )
+  ) cudaPackages
+)
