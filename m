From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bitandbytes: fix build with CUDA 13
Date: Tue, 22 Sep 2026 15:01:05 +0000
Message-ID: <565883.patch.bc4ff070d029@nixpkgs.nixlore.dev>
In-Reply-To: <565883@nixpkgs.nixlore.dev>
References: <565883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565883/commits/bc4ff070d02916d0f5107ce16570b16d3a338c82
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise fails with:

```
./include/cuda_runtime.h:82:10:
fatal error: crt/host_config.h: No such file or directory
   82 | #include "crt/host_config.h"
```

Not sure if it is the best fix.

Tested by building
`pkgsCuda.cudaPackages_13_2.pkgs.python314Packages.bitsandbytes`
---
 pkgs/development/python-modules/bitsandbytes/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
index 3803a930476d..21210fe4f06a 100644
--- a/pkgs/development/python-modules/bitsandbytes/default.nix
+++ b/pkgs/development/python-modules/bitsandbytes/default.nix
@@ -129,6 +129,9 @@ buildPythonPackage (finalAttrs: {
 
   buildInputs =
     lib.optional cudaSupport cuda-redist
+    ++ lib.optional (
+      cudaSupport && lib.versionAtLeast cudaPackages.cudaMajorVersion "13"
+    ) cudaPackages.cuda_crt
     ++ lib.optionals rocmSupport (
       with rocmPackages;
       [
