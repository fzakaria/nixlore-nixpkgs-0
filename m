From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mir-eval: 0.8.2 -> 0.8.2-unstable-2026-11-06
Date: Tue, 10 Nov 2026 03:02:21 +0000
Message-ID: <585882.patch.590070b9c022@nixpkgs.nixlore.dev>
In-Reply-To: <585882@nixpkgs.nixlore.dev>
References: <585882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585882/commits/590070b9c0224cb04dac06d6f6c5f683b7392357
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 0.8.2 image comparison baselines were generated with an older
matplotlib, so all 19 tests in tests/test_display.py fail with
matplotlib 3.11 on font rendering alone. Upstream regenerated the
baselines and dropped `--mpl` from the default pytest addopts.
---
 pkgs/development/python-modules/mir-eval/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mir-eval/default.nix b/pkgs/development/python-modules/mir-eval/default.nix
index ba1bca747865..8fcf43de2178 100644
--- a/pkgs/development/python-modules/mir-eval/default.nix
+++ b/pkgs/development/python-modules/mir-eval/default.nix
@@ -14,14 +14,18 @@
 
 buildPythonPackage rec {
   pname = "mir-eval";
-  version = "0.8.2";
+  version = "0.8.2-unstable-2026-11-06";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mir-evaluation";
     repo = "mir_eval";
-    tag = version;
-    hash = "sha256-Dq/kqoTY8YGATsr6MSgfQxkWvFpmH/Pf1pKBLPApylY=";
+    # Switch back to `tag = version` once upstream releases a version with the
+    # matplotlib 3.11 test baselines:
+    # https://github.com/mir-evaluation/mir_eval/pull/440
+    # tag = version;
+    rev = "fc60fd435ecaf2bb05949938c39b130f17026c79";
+    hash = "sha256-ZR7zzh+W7HVMKZ4lmJaTSbBUZp7UrO+PMy+0I2O7i8I=";
   };
 
   build-system = [ setuptools ];
