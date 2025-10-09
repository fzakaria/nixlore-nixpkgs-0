From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/60] cudaPackages.tests.redists-installed: init
Date: Thu, 09 Oct 2025 22:41:13 +0000
Message-ID: <450477.patch.ec702488f5d3@nixpkgs.nixlore.dev>
In-Reply-To: <450477@nixpkgs.nixlore.dev>
References: <450477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450477/commits/ec702488f5d304bed5f52df91cdb6adf013f40f7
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
