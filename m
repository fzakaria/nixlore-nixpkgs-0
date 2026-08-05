From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] home-assistant.python3Packages.pytest-homeassistant-custom-component: 0.13.348 -> 0.13.353
Date: Wed, 05 Aug 2026 17:38:17 +0000
Message-ID: <549606.patch.0a33360f71e4@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/0a33360f71e46f594701aad1044abf0483d334ef
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MatthewFlamm/pytest-homeassistant-custom-component/compare/0.13.348...0.13.353

Changelog: https://github.com/MatthewFlamm/pytest-homeassistant-custom-component/blob/0.13.353/CHANGELOG.md
---
 .../pytest-homeassistant-custom-component.nix |  8 ++-----
 .../home-assistant/syrupy-5.5-compat.patch    | 22 -------------------
 2 files changed, 2 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/syrupy-5.5-compat.patch

diff --git a/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix b/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
index effce4f8641f..b017f1a18522 100644
--- a/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
+++ b/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "pytest-homeassistant-custom-component";
-  version = "0.13.348";
+  version = "0.13.353";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -28,13 +28,9 @@ buildPythonPackage rec {
     owner = "MatthewFlamm";
     repo = "pytest-homeassistant-custom-component";
     tag = version;
-    hash = "sha256-pqfTyYvg79QM6kIym8iVGCx4lcZXZFjisjx0lmNb6sU=";
+    hash = "sha256-vBcAj0beBdBRKO1Z8y8dA466UG/xmMHLXTwdgX8HHTc=";
   };
 
-  patches = [
-    ./syrupy-5.5-compat.patch
-  ];
-
   build-system = [ setuptools ];
 
   pythonRemoveDeps = true;
diff --git a/pkgs/servers/home-assistant/syrupy-5.5-compat.patch b/pkgs/servers/home-assistant/syrupy-5.5-compat.patch
deleted file mode 100644
index 6daa3478612b..000000000000
--- a/pkgs/servers/home-assistant/syrupy-5.5-compat.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/src/pytest_homeassistant_custom_component/syrupy.py b/src/pytest_homeassistant_custom_component/syrupy.py
-index 2eadcd3..2f90ab6 100644
---- a/src/pytest_homeassistant_custom_component/syrupy.py
-+++ b/src/pytest_homeassistant_custom_component/syrupy.py
-@@ -22,7 +22,7 @@ from syrupy.location import PyTestLocation
- from syrupy.report import SnapshotReport
- from syrupy.session import ItemStatus, SnapshotSession
- from syrupy.types import PropertyFilter, PropertyMatcher, PropertyPath, SerializableData
--from syrupy.utils import is_xdist_controller, is_xdist_worker
-+from syrupy.utils import is_xdist_worker
- import voluptuous as vol
- import voluptuous_serialize
- 
-@@ -410,8 +410,6 @@ def override_syrupy_finish(self: SnapshotSession) -> int:
-                 indent=2,
-             )
-         return exitstatus
--    if is_xdist_controller():
--        return exitstatus
- 
-     if needs_xdist_merge:
-         worker_count = None
