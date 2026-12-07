From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.keras: fix on aarch64-linux
Date: Mon, 07 Dec 2026 18:10:54 +0000
Message-ID: <598861.patch.06b1aa57f4c2@nixpkgs.nixlore.dev>
In-Reply-To: <598861@nixpkgs.nixlore.dev>
References: <598861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598861/commits/06b1aa57f4c295b38545993be724ffb8c68d1950
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keras/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index 5e420fd7e7bd..1072a65e0f1e 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -109,6 +109,10 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # Hangs forever
     "test_fit_with_data_adapter"
+
+    # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
+    # RuntimeError: Failed to initialize cpuinfo!
+    "test_dynamic_backend_op_attribute_fallback_torch"
   ];
 
   disabledTestPaths = [
