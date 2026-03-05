From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.prowlpy: init at 1.1.3
Date: Thu, 05 Mar 2026 15:16:13 +0000
Message-ID: <496911.patch.0957dc9d722a@nixpkgs.nixlore.dev>
In-Reply-To: <496911@nixpkgs.nixlore.dev>
References: <496911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496911/commits/0957dc9d722a38bcf337921a42eb65a7b5484608
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a0dc8c2e01000502a8defe60c51ee35cce20af9e)
---
 .../python-modules/prowlpy/default.nix        | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/prowlpy/default.nix

diff --git a/pkgs/development/python-modules/prowlpy/default.nix b/pkgs/development/python-modules/prowlpy/default.nix
new file mode 100644
index 000000000000..1c854f0136e8
--- /dev/null
+++ b/pkgs/development/python-modules/prowlpy/default.nix
@@ -0,0 +1,64 @@
+{
+  buildPythonPackage,
+  click,
+  fetchFromGitHub,
+  httpx,
+  lib,
+  loguru,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  respx,
+  setuptools,
+  xmltodict,
+}:
+
+buildPythonPackage rec {
+  pname = "prowlpy";
+  version = "1.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "OMEGARAZER";
+    repo = "prowlpy";
+    tag = "v${version}";
+    hash = "sha256-AotlO1CTe1jv9nu9drQWXYi445Pl5c+89/ep3i+vWwA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    httpx
+    xmltodict
+  ]
+  ++ httpx.optional-dependencies.http2;
+
+  optional-dependencies = {
+    cli = [
+      click
+      loguru
+    ];
+  };
+
+  pythonImportsCheck = [ "prowlpy" ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+    respx
+  ]
+  ++ lib.concatLists (lib.attrValues optional-dependencies);
+
+  # tests fail without this
+  pytestFlags = [ "-v" ];
+
+  meta = {
+    changelog = "https://github.com/OMEGARAZER/prowlpy/blob/${src.tag}/CHANGELOG.md";
+    description = "Send push notifications to iPhones using the Prowl API";
+    homepage = "https://github.com/OMEGARAZER/prowlpy";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "prowlpy";
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 27e0006e1741..85f6aee7f32b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12479,6 +12479,8 @@ self: super: with self; {
 
   prov = callPackage ../development/python-modules/prov { };
 
+  prowlpy = callPackage ../development/python-modules/prowlpy { };
+
   prox-tv = callPackage ../development/python-modules/prox-tv { };
 
   proxmoxer = callPackage ../development/python-modules/proxmoxer { };
