From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocmPackages.llvm.llvm: remove already applied patch
Date: Mon, 19 Jan 2026 02:27:48 +0000
Message-ID: <481503.patch.cc5a9625e2db@nixpkgs.nixlore.dev>
In-Reply-To: <481503@nixpkgs.nixlore.dev>
References: <481503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481503/commits/cc5a9625e2db7b1e56f6fae931b425c70130457f
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently build fails with:

       > applying patch /nix/store/ky4c0qd013w3x0qz3m5vxa1yqr36yja6-6ee49080e4bb43efe7ede10bed15935853bbd434.patch
       > patching file lib/Analysis/ConstantFolding.cpp
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file lib/Analysis/ConstantFolding.cpp.rej
       For full logs, run:
         nix log /nix/store/9rzpdwsa4mkp7rd8vhh4j1sjjfvslhhi-llvm-20.0.0-rocm.drv
---
 pkgs/development/rocm-modules/llvm/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/rocm-modules/llvm/default.nix b/pkgs/development/rocm-modules/llvm/default.nix
index 2c8a83124103..3d5db0710d41 100644
--- a/pkgs/development/rocm-modules/llvm/default.nix
+++ b/pkgs/development/rocm-modules/llvm/default.nix
@@ -285,13 +285,6 @@ overrideLlvmPackagesRocm (s: {
       # TODO: consider reapplying "Don't include aliases in RegisterClassInfo::IgnoreCSRForAllocOrder"
       # it was reverted as it's a pessimization for non-GPU archs, but this compiler
       # is used mostly for amdgpu
-
-      # fix build w/ glibc-2.42
-      (fetchpatch {
-        url = "https://github.com/llvm/llvm-project/commit/6ee49080e4bb43efe7ede10bed15935853bbd434.patch";
-        hash = "sha256-DHEhTC3IWjWksMTD4RqsPQBTKKJOJcNCt16xsEe0QZs=";
-        relative = "llvm";
-      })
     ];
     dontStrip = profilableStdenv;
     hardeningDisable = [ "all" ];
