From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/60] cudaPackages.tests.redists-unpacked: init
Date: Thu, 09 Oct 2025 22:41:12 +0000
Message-ID: <450477.patch.4f409e76a1f7@nixpkgs.nixlore.dev>
In-Reply-To: <450477@nixpkgs.nixlore.dev>
References: <450477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450477/commits/4f409e76a1f743b510551d7d5f9984ff56b8b1be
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
