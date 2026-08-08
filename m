From: "1sixth" <1sixth@azc.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.ck4inductor: don't check python metadata
Date: Sat, 08 Aug 2026 12:11:18 +0000
Message-ID: <550465.patch.189d64565263@nixpkgs.nixlore.dev>
In-Reply-To: <550465@nixpkgs.nixlore.dev>
References: <550465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550465/commits/189d645652636d8271d6faa00dd897862d9cce70
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream uses the distribution name "rocm-composable-kernel".
---
 pkgs/development/rocm-modules/composable_kernel/ck4inductor.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/rocm-modules/composable_kernel/ck4inductor.nix b/pkgs/development/rocm-modules/composable_kernel/ck4inductor.nix
index d41ac17f8207..6c8839fb75f6 100644
--- a/pkgs/development/rocm-modules/composable_kernel/ck4inductor.nix
+++ b/pkgs/development/rocm-modules/composable_kernel/ck4inductor.nix
@@ -15,6 +15,8 @@ buildPythonPackage {
     setuptools-scm
   ];
   inherit (composable_kernel) version src sourceRoot;
+  # Upstream uses the distribution name "rocm-composable-kernel".
+  dontCheckPythonMetadata = true;
   pythonImportsCheck = [
     "ck4inductor"
     "ck4inductor.universal_gemm.gen_instances"
