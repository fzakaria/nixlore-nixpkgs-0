From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.yabadaba: 0.3.2 -> 0.4.0
Date: Wed, 19 Aug 2026 22:56:05 +0000
Message-ID: <554506.patch.12eb6b141100@nixpkgs.nixlore.dev>
In-Reply-To: <554506@nixpkgs.nixlore.dev>
References: <554506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554506/commits/12eb6b141100fb8e7d5a82c63f8b41b5c4c51d87
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/usnistgov/yabadaba/compare/v0.3.2...v0.4.0

Changelog: https://github.com/usnistgov/yabadaba/releases/tag/v0.4.0
---
 .../python-modules/yabadaba/default.nix       | 26 +++++++------------
 1 file changed, 10 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/yabadaba/default.nix b/pkgs/development/python-modules/yabadaba/default.nix
index 4af3f9517136..5be4a31d18ee 100644
--- a/pkgs/development/python-modules/yabadaba/default.nix
+++ b/pkgs/development/python-modules/yabadaba/default.nix
@@ -1,40 +1,34 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  setuptools,
-
-  # dependencies
   cdcs,
   datamodeldict,
+  fetchFromGitHub,
   ipython,
   lxml,
   numpy,
   pandas,
   pillow,
   pymongo,
-  tqdm,
-
-  # tests
   pytestCheckHook,
+  tqdm,
+  uv-build,
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "yabadaba";
-  version = "0.3.2";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "usnistgov";
     repo = "yabadaba";
-    tag = "v${version}";
-    hash = "sha256-ZVV/2/RyDj707OEWcwFgQjJImgoiv91ZEutT3RBuWus=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nXGQT/c+Sio3VQTqHY3SOiqJRQCQxZ/o0RCQGptcQig=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ uv-build ];
 
   dependencies = [
     cdcs
@@ -58,8 +52,8 @@ buildPythonPackage rec {
   meta = {
     description = "Abstraction layer allowing for common interactions with databases and records";
     homepage = "https://github.com/usnistgov/yabadaba";
-    changelog = "https://github.com/usnistgov/yabadaba/releases/tag/v${version}";
+    changelog = "https://github.com/usnistgov/yabadaba/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
