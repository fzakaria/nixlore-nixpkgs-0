From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.numpy: re-enable not failing anymore test
Date: Mon, 24 Aug 2026 18:09:37 +0000
Message-ID: <556143.patch.8ea2ac89afa7@nixpkgs.nixlore.dev>
In-Reply-To: <556143@nixpkgs.nixlore.dev>
References: <556143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556143/commits/8ea2ac89afa712ceb37ef2ee8ccff13dfc8e46ed
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpy/2.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
index 075a3b941868..116d3c740b47 100644
--- a/pkgs/development/python-modules/numpy/2.nix
+++ b/pkgs/development/python-modules/numpy/2.nix
@@ -149,10 +149,6 @@ buildPythonPackage (finalAttrs: {
 
   disabledTests = [
   ]
-  ++ lib.optionals (pythonAtLeast "3.13") [
-    # https://github.com/numpy/numpy/issues/26713
-    "test_iter_refcount"
-  ]
   ++ lib.optionals stdenv.hostPlatform.isAarch32 [
     # https://github.com/numpy/numpy/issues/24548
     "test_impossible_feature_enable" # AssertionError: Failed to generate error
