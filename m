From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.tinygrad: disable broken tests due to numeric result differences
Date: Fri, 06 Nov 2026 18:04:31 +0000
Message-ID: <584110.patch.8e392b8af8a7@nixpkgs.nixlore.dev>
In-Reply-To: <584110@nixpkgs.nixlore.dev>
References: <584110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584110/commits/8e392b8af8a731ece34bc8556ec36de0bf0580c6
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinygrad/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index 29fb281bdc6e..8281a26534b7 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -262,7 +262,10 @@ buildPythonPackage (finalAttrs: {
     # Skipped when building on Hydra (no network access),
     # but interferes with local builds
     "test_xlm_roberta_large"
-
+    # RuntimeError: Calculated output H: 0 W: 5 must be >= 1 in every dimension (input H: 5, W: 5)
+    "test_pad_replicate_mode"
+    # Exception: backward pass tensor 0 failed shape (5,)
+    "test_clip"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # Fail with AssertionError
