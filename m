From: "Peter Waller" <peter.waller@arm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynndescent: enable on aarch64-linux
Date: Thu, 12 Nov 2026 10:12:45 +0000
Message-ID: <587109.patch.44dd2ed157d4@nixpkgs.nixlore.dev>
In-Reply-To: <587109@nixpkgs.nixlore.dev>
References: <587109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587109/commits/44dd2ed157d4339ae43bc213b0e66e1999a2c3f8
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current Numba and llvmlite stack runs PyNNDescent without the
previously reported segmentation faults. Remove the platform exclusion
so PyNNDescent and dependents such as UMAP are available on
aarch64-linux.

Validated the packaged checks for python3Packages.pynndescent and
python3Packages.umap-learn on aarch64-linux, without unsupported-system
or broken-package overrides. Existing test exclusions remain unchanged.

Tested with Python 3.14.10, Numba 0.67.0 and llvmlite 0.49.0.

ZHF: #584347
Assisted-by: Codex (GPT-6)
---
 pkgs/development/python-modules/pynndescent/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/pynndescent/default.nix b/pkgs/development/python-modules/pynndescent/default.nix
index 936ff2572571..fdc3b7b84adb 100644
--- a/pkgs/development/python-modules/pynndescent/default.nix
+++ b/pkgs/development/python-modules/pynndescent/default.nix
@@ -59,10 +59,5 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/lmcinnes/pynndescent/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ mic92 ];
-    badPlatforms = [
-      # The majority of tests are crashing:
-      # Fatal Python error: Segmentation fault
-      "aarch64-linux"
-    ];
   };
 })
