From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: 15 -> 16
Date: Sun, 20 Sep 2026 20:34:22 +0000
Message-ID: <537781.c5752485556@nixpkgs.nixlore.dev>
In-Reply-To: <537781@nixpkgs.nixlore.dev>
References: <537781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537781#issuecomment-5752485556
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with https://github.com/microsoft/onnxruntime/pull/31346#issuecomment-5688923246 from upstream, i can confirm we are now able to build onnxruntime with gcc 16, just by specifying this patch (i did so on top of `wip-gcc-16`). i'll wait a moment to see if upstream has a way they want to solve this, but this should be a path forward for us and solves the biggest remaining blocker :D

```patch
diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index b1a972d4d2..1850f55e30 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -293,6 +293,7 @@
     (lib.cmakeBool "onnxruntime_USE_MIGRAPHX" rocmSupport)
     (lib.cmakeBool "onnxruntime_USE_COREML" coremlSupport)
     (lib.cmakeBool "onnxruntime_ENABLE_LTO" (!cudaSupport || cudaPackages.cudaOlder "12.8"))
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-D_GLIBCXX_USE_OLD_GENERATE_CANONICAL")
   ]
   ++ lib.optionals openvinoSupport [
     (lib.cmakeBool "onnxruntime_USE_OPENVINO" true)
```
