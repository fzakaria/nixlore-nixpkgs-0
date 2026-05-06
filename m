From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.hyper-connections: disable failing test on aarch64-linux
Date: Wed, 06 May 2026 06:19:20 +0000
Message-ID: <517146.patch.b98b7e2f6384@nixpkgs.nixlore.dev>
In-Reply-To: <517146@nixpkgs.nixlore.dev>
References: <517146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517146/commits/b98b7e2f638436972586ec219e966f3ea166907e
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hyper-connections/default.nix           | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/hyper-connections/default.nix b/pkgs/development/python-modules/hyper-connections/default.nix
index 2a79418a5826..b0ec4af38158 100644
--- a/pkgs/development/python-modules/hyper-connections/default.nix
+++ b/pkgs/development/python-modules/hyper-connections/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   hatchling,
   pytestCheckHook,
+  stdenv,
   torch,
   torch-einops-utils,
 }:
@@ -31,6 +32,12 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTests = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # torch's cpuinfo init fails to parse /sys/devices/system/cpu/{possible,present}
+    # in the build sandbox on aarch64-linux, breaking `.half()` calls
+    "test_mhc_dtype_restoration"
+  ];
+
   pythonImportsCheck = [ "hyper_connections" ];
 
   meta = {
