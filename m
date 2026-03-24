From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.10.0 -> 2.11.0
Date: Tue, 24 Mar 2026 05:26:57 +0000
Message-ID: <502810.c4115494133@nixpkgs.nixlore.dev>
In-Reply-To: <502810@nixpkgs.nixlore.dev>
References: <502810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502810#issuecomment-4115494133
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One small change only to unbreak ROCm:
```diff
commit 1af023208f13fc95addc4dc5930afa6d1dfd28a3 (HEAD -> update/python3Packages.torch)
Author: Luna Nova <git@lunnova.dev>
Date:   Mon Mar 23 21:05:11 2026 -0700

    python3Packages.torch: fix ROCm build by dropping obsolete gloo patch
    
    substitute to get hipify to work no longer needed, now causes Failed to get hipify files list!

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index c2028ccd7036..3c78d2b3ff67 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -360,10 +360,6 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
       '"${lib.getExe' targetPackages.stdenv.cc "${targetPackages.stdenv.cc.targetPrefix}c++"}"'
   ''
   + lib.optionalString rocmSupport ''
-    # https://github.com/facebookincubator/gloo/pull/297
-    substituteInPlace third_party/gloo/cmake/Hipify.cmake \
-      --replace-fail "\''${HIPIFY_COMMAND}" "python \''${HIPIFY_COMMAND}"
-
     # Doesn't pick up the environment variable?
     substituteInPlace third_party/kineto/libkineto/CMakeLists.txt \
       --replace-fail "\''$ENV{ROCM_SOURCE_DIR}" "${rocmtoolkit_joined}"
```
Noticed we might be wasting space from aotriton contents getting copied into torch instead of linked to aotriton's out, seems like a preexisting issue and non-blocking.
