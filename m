From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/99] cudaPackages.tests.redists-unpacked: init
Date: Thu, 28 Aug 2025 00:23:56 +0000
Message-ID: <437723.patch.fb03f6ad14f9@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/fb03f6ad14f97ea094f9a978397c23bb31ad6fe6
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../packages/tests/redists-unpacked.nix            | 14 ++++++++++++++
 1 file changed, 14 insertions(+)
 create mode 100644 pkgs/development/cuda-modules/packages/tests/redists-unpacked.nix

diff --git a/pkgs/development/cuda-modules/packages/tests/redists-unpacked.nix b/pkgs/development/cuda-modules/packages/tests/redists-unpacked.nix
new file mode 100644
index 000000000000..f822210b5889
--- /dev/null
+++ b/pkgs/development/cuda-modules/packages/tests/redists-unpacked.nix
@@ -0,0 +1,14 @@
+{
+  cudaNamePrefix,
+  cudaPackages,
+  lib,
+  linkFarm,
+}:
+linkFarm "${cudaNamePrefix}-redists-unpacked" (
+  lib.concatMapAttrs (
+    name: attr:
+    lib.optionalAttrs (attr ? passthru.redistName && attr.src or null != null) {
+      ${name} = attr.src;
+    }
+  ) cudaPackages
+)
