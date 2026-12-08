From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch: remove obsolete USE_FBGEMM_GENAI
Date: Tue, 08 Dec 2026 16:07:29 +0000
Message-ID: <599462.patch.e1704ef945ea@nixpkgs.nixlore.dev>
In-Reply-To: <599462@nixpkgs.nixlore.dev>
References: <599462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599462/commits/e1704ef945ea8b5d7019c37472ff3b47c5ae3d14
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option was renamed USE_MSLK in torch 2.11 (pytorch/pytorch#172224), so
setting it had no effect: MSLK is already enabled by default for gfx942/gfx950.
It builds fine for both targets.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/torch/source/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index cf054210a34b..3c7e7a92fc86 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -575,9 +575,6 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     AOTRITON_INSTALLED_PREFIX = "${rocmPackages.aotriton}";
     # Don't copy AOTriton to output, load from AOTriton package
     BUILD_AOTRITON_INTO_WHEEL = false;
-    # Broken HIP flag setup, fails to compile due to not finding rocthrust
-    # Only supports gfx942 so let's turn it off for now
-    USE_FBGEMM_GENAI = setBool false;
   };
 
   cmakeFlags = [
