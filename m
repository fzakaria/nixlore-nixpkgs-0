From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.cudnn-frontend: build fails
Date: Fri, 24 Jul 2026 23:24:18 +0000
Message-ID: <544701.c5075512403@nixpkgs.nixlore.dev>
In-Reply-To: <544701@nixpkgs.nixlore.dev>
References: <544701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544701#issuecomment-5075512403
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker I see in your wip PR (https://github.com/NixOS/nixpkgs/pull/545092) you already summarised the root cause but i'll put it here too for anyone reading this thread. As of https://github.com/Kitware/CMake/commit/a345c0e193dc97e526b7877e0fde542b415805a5 if `CUDAToolkit_ROOT` is set and `bin/nvcc` isn't in the list then it just fails, whereas before it would fall through to a search that included PATH. Since that's what happens in `setup-cuda-hook.sh` (`cuda_nvcc` is in nativeBuildInputs so the for loop at the start of `setupCUDAToolkit_ROOT()` misses it bc it only collects host-side deps), builds relying on nvcc fail

Your PR does a fair bit of refactoring so I could imagine it will take a while to finish & merge (could be wrong!), but I wonder if it would be worth just doing the cheap fix of just adding nvcc to `CUDAToolkit_ROOT` in the meantime since currently a bunch of packages that use `find_package(CUDAToolkit)` are broken (eg #545286 which is why I was looking at this).

This patch makes that fix and I tested it by building both `ollama-cuda` and `cudaPackages.cudnn-frontend` and they both work (could also add a comment to explain it but your pr blows this all away anyway):
Patch
```patch
diff --git a/pkgs/development/cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh b/pkgs/development/cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh
index df43187b703d..03f98bf3a409 100644
--- a/pkgs/development/cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh
+++ b/pkgs/development/cuda-modules/packages/setupCudaHook/setup-cuda-hook.sh
@@ -55,6 +55,11 @@ setupCUDAToolkit_ROOT() {
     fi
   done

+  local nvccExe
+  if nvccExe="$(type -P nvcc)"; then
+    addToSearchPathWithCustomDelimiter ";" CUDAToolkit_ROOT "${nvccExe%/bin/nvcc}"
+  fi
+
   # Use array form so semicolon-separated lists are passed safely.
   if [[ -n ${CUDAToolkit_INCLUDE_DIR-} ]]; then
     cmakeFlagsArray+=("-DCUDAToolkit_INCLUDE_DIR=${CUDAToolkit_INCLUDE_DIR}")
```
I know this would also trigger a mass rebuild but it's much simpler to review and reason about the implications of it. But also I'm not super familiar with the usual processes around cuda things in nixpkgs so let me know what you think!
