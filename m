From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stable-baselines3: 2.7.1 -> 2.8.0
Date: Wed, 01 Apr 2026 16:12:25 +0000
Message-ID: <505734.patch.21d272311036@nixpkgs.nixlore.dev>
In-Reply-To: <505734@nixpkgs.nixlore.dev>
References: <505734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505734/commits/21d27231103629a9ef727eccb24853613730ad87
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DLR-RM/stable-baselines3/compare/v2.7.1...v2.8.0

Changelog: https://github.com/DLR-RM/stable-baselines3/releases/tag/v2.8.0
---
 .../stable-baselines3/default.nix             | 23 +++++--------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/stable-baselines3/default.nix b/pkgs/development/python-modules/stable-baselines3/default.nix
index c6a81f6be253..cb752b201af5 100644
--- a/pkgs/development/python-modules/stable-baselines3/default.nix
+++ b/pkgs/development/python-modules/stable-baselines3/default.nix
@@ -20,31 +20,20 @@
   rich,
   tqdm,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "stable-baselines3";
-  version = "2.7.1";
+  version = "2.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DLR-RM";
     repo = "stable-baselines3";
-    tag = "v${version}";
-    hash = "sha256-ucfdXyOYgevrKQ+RQbuoLjhGEvlzwH80yognMNbJlgQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eMtkcPvTtdy0gqedCD8NxlC85rDEB9Dam5fIKujEWp4=";
   };
 
-  postPatch =
-    # Environment version v0 for `CliffWalking` is deprecated
-    ''
-      substituteInPlace "tests/test_vec_normalize.py" \
-        --replace-fail "CliffWalking-v0" "CliffWalking-v1"
-    '';
-
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [
-    "gymnasium"
-  ];
-
   dependencies = [
     cloudpickle
     gymnasium
@@ -83,8 +72,8 @@ buildPythonPackage rec {
   meta = {
     description = "PyTorch version of Stable Baselines, reliable implementations of reinforcement learning algorithms";
     homepage = "https://github.com/DLR-RM/stable-baselines3";
-    changelog = "https://github.com/DLR-RM/stable-baselines3/releases/tag/v${version}";
+    changelog = "https://github.com/DLR-RM/stable-baselines3/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ derdennisop ];
   };
-}
+})
