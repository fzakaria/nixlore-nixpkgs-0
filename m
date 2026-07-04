From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.tokenspeed-mla: fix nvidia_cutlass_dsl binary patching
Date: Sat, 04 Jul 2026 13:25:15 +0000
Message-ID: <538374.patch.e519cce9e637@nixpkgs.nixlore.dev>
In-Reply-To: <538374@nixpkgs.nixlore.dev>
References: <538374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538374/commits/e519cce9e637d92bda421749e658e84fc079a1b5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tokenspeed-mla/bin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tokenspeed-mla/bin.nix b/pkgs/development/python-modules/tokenspeed-mla/bin.nix
index 832d2d5eff19..35c76430fbd8 100644
--- a/pkgs/development/python-modules/tokenspeed-mla/bin.nix
+++ b/pkgs/development/python-modules/tokenspeed-mla/bin.nix
@@ -61,7 +61,7 @@ buildPythonPackage (finalAttrs: {
     # libtvm_ffi.so
     addAutoPatchelfSearchPath "${apache-tvm-ffi}/${python.sitePackages}/tvm_ffi/lib"
     # libcute_dsl_runtime.so
-    addAutoPatchelfSearchPath "${nvidia-cutlass-dsl-libs-base}/${python.sitePackages}/nvidia_cutlass_dsl/lib"
+    addAutoPatchelfSearchPath "${nvidia-cutlass-dsl-libs-base}/${python.sitePackages}/nvidia_cutlass_dsl"/cu*/lib
   '';
 
   pythonImportsCheck = [ "tokenspeed_mla" ];
