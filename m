From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dill: 0.4.0-unstable-2025-11-09 -> 0.4.1
Date: Mon, 19 Jan 2026 17:28:04 +0000
Message-ID: <481704.patch.96fd2895f3de@nixpkgs.nixlore.dev>
In-Reply-To: <481704@nixpkgs.nixlore.dev>
References: <481704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481704/commits/96fd2895f3de34dafd7ab775d8a1f068e555f681
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/uqfoundation/dill/compare/d948ecd748772f2812361982ec1496da0cd47b53...0.4.1

Changelog: https://github.com/uqfoundation/dill/releases/tag/0.4.1
---
 pkgs/development/python-modules/dill/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/dill/default.nix b/pkgs/development/python-modules/dill/default.nix
index d04dd0ec6a64..3f5a6357f439 100644
--- a/pkgs/development/python-modules/dill/default.nix
+++ b/pkgs/development/python-modules/dill/default.nix
@@ -12,17 +12,17 @@
 
 buildPythonPackage rec {
   pname = "dill";
-  version = "0.4.0-unstable-2025-11-09";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "uqfoundation";
     repo = "dill";
-    rev = "d948ecd748772f2812361982ec1496da0cd47b53";
-    hash = "sha256-/A84BpZnwSwsEYqLL0Xdf8OjJtg1UMu6dig3QEN+n1A=";
+    tag = version;
+    hash = "sha256-Yh9WvescLgV7DmxGBTGKsb29+eRzF9qjZMg0DQQyLyY=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   checkPhase = ''
     runHook preCheck
@@ -39,7 +39,7 @@ buildPythonPackage rec {
   meta = {
     description = "Serialize all of python (almost)";
     homepage = "https://github.com/uqfoundation/dill/";
-    changelog = "https://github.com/uqfoundation/dill/releases/tag/dill-${version}";
+    changelog = "https://github.com/uqfoundation/dill/releases/tag/${src.tag}";
     license = lib.licenses.bsd3;
   };
 }
