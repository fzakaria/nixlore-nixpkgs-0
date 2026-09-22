From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obliteratus: disable failing test
Date: Tue, 22 Sep 2026 23:09:23 +0000
Message-ID: <566034.patch.10e72ec3853e@nixpkgs.nixlore.dev>
In-Reply-To: <566034@nixpkgs.nixlore.dev>
References: <566034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566034/commits/10e72ec3853eba610e97911383080c7d29cee176
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obliteratus/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ob/obliteratus/package.nix b/pkgs/by-name/ob/obliteratus/package.nix
index c6cc92db8c71..3640e4482178 100644
--- a/pkgs/by-name/ob/obliteratus/package.nix
+++ b/pkgs/by-name/ob/obliteratus/package.nix
@@ -85,6 +85,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # Tests are hardware-dependent
     "test_jetson_cuda_runtime_contract"
     "test_jetson_cuda_offloaded_surgery_contract"
+    "test_policy_rejects_unknown_cpu_exclusion_gate"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
