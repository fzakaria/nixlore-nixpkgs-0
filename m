From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] volatility3: use license from `lib.licenses`
Date: Wed, 19 Aug 2026 09:21:45 +0000
Message-ID: <554235.patch.b32cfa5efb59@nixpkgs.nixlore.dev>
In-Reply-To: <554235@nixpkgs.nixlore.dev>
References: <554235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554235/commits/b32cfa5efb59f42356b83297bce28f4ac672a6f7
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/volatility3/package.nix | 6 +-----
 pkgs/top-level/cuda-packages.nix        | 2 +-
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/vo/volatility3/package.nix b/pkgs/by-name/vo/volatility3/package.nix
index f7062f825139..8c7fc6eca9e0 100644
--- a/pkgs/by-name/vo/volatility3/package.nix
+++ b/pkgs/by-name/vo/volatility3/package.nix
@@ -54,11 +54,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     description = "Volatile memory extraction frameworks";
     homepage = "https://www.volatilityfoundation.org/";
     changelog = "https://github.com/volatilityfoundation/volatility3/releases/tag/${finalAttrs.src.tag}";
-    license = {
-      # Volatility Software License 1.0
-      free = false;
-      url = "https://www.volatilityfoundation.org/license/vsl-v1.0";
-    };
+    license = lib.licenses.vol-sl;
     maintainers = with lib.maintainers; [
       caverav
       fab
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 9b2664e494e6..b4917064e50f 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -3,7 +3,7 @@
   callPackage,
   config,
   lib,
-}:
+  }:
 let
   mkCudaPackages =
     manifestVersions:
