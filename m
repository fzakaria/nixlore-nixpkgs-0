From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.optype: 0.15.0 -> 0.18.0
Date: Thu, 27 Aug 2026 04:15:07 +0000
Message-ID: <556908.patch.0e1cc1b4ab70@nixpkgs.nixlore.dev>
In-Reply-To: <556908@nixpkgs.nixlore.dev>
References: <556908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556908/commits/0e1cc1b4ab70f479b29c433e35851bab95083aa8
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jorenham/optype/compare/v0.15.0...v0.18.0
---
 pkgs/development/python-modules/optype/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/optype/default.nix b/pkgs/development/python-modules/optype/default.nix
index 96b42b3cea20..e1ab31376f88 100644
--- a/pkgs/development/python-modules/optype/default.nix
+++ b/pkgs/development/python-modules/optype/default.nix
@@ -12,19 +12,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "optype";
-  version = "0.15.0";
+  version = "0.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jorenham";
     repo = "optype";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tzbS+CeWGxMXK1LFN/LslI6kfbVQPjqYlDB7fX0ogfU=";
+    hash = "sha256-mtcGblOEyLfOmBwQCC+jX9wvpXiRJE/DNPfPMpcKEOI=";
   };
 
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.16,<0.10.0" uv_build
+    substituteInPlace tests/numpy/test_any_array.py \
+      --replace-fail "np.timedelta64(0)" "np.timedelta64(0, \"s\")"
   '';
 
   build-system = [
