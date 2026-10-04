From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.{triton,torch}: fix eval on unsupported systems
Date: Sun, 04 Oct 2026 22:13:19 +0000
Message-ID: <570304.patch.97120869119a@nixpkgs.nixlore.dev>
In-Reply-To: <570304@nixpkgs.nixlore.dev>
References: <570304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570304/commits/97120869119aef835f72083972da389633994785
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/source/default.nix | 2 +-
 pkgs/development/python-modules/triton/default.nix       | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 319a2db951cd..d462c1cd428b 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -69,7 +69,7 @@
   hypothesis,
   psutil,
   # ROCm build and `torch.compile` requires `triton`
-  tritonSupport ? (!stdenv.hostPlatform.isDarwin),
+  tritonSupport ? (lib.meta.availableOn stdenv.hostPlatform triton),
   triton,
 
   # TODO: 1. callPackage needs to learn to distinguish between the task
diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index b162307dd88d..b82dcbe3e6f4 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -410,7 +410,7 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     description = "Language and compiler for writing highly efficient custom Deep-Learning primitives";
     homepage = "https://github.com/triton-lang/triton";
     changelog = "https://github.com/triton-lang/triton/releases/tag/${finalAttrs.src.tag}";
-    platforms = lib.platforms.linux;
+    platforms = lib.intersectLists lib.platforms.linux llvm.meta.platforms;
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       GaetanLepage
