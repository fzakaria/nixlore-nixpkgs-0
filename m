From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pagerduty: init at 7.2.0
Date: Thu, 26 Nov 2026 00:17:07 +0000
Message-ID: <593360.patch.735897df39ff@nixpkgs.nixlore.dev>
In-Reply-To: <593360@nixpkgs.nixlore.dev>
References: <593360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593360/commits/735897df39ff8851f7e8d80f53bfc228d9ff365a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python library supplying client classes for PagerDuty's
public APIs

https://github.com/PagerDuty/python-pagerduty
---
 .../python-modules/pagerduty/default.nix      | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/pagerduty/default.nix

diff --git a/pkgs/development/python-modules/pagerduty/default.nix b/pkgs/development/python-modules/pagerduty/default.nix
new file mode 100644
index 000000000000..e2c401ce3980
--- /dev/null
+++ b/pkgs/development/python-modules/pagerduty/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  httpx2,
+  nix-update-script,
+  pytestCheckHook,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pagerduty";
+  version = "7.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PagerDuty";
+    repo = "python-pagerduty";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ljhl1/uWpdCXK1CoiEo6KDYPxh/KbI5hxEAHs2rQbM4=";
+  };
+
+  build-system = [ uv-build ];
+
+  dependencies = [ httpx2 ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pagerduty" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python library supplying client classes for PagerDuty's public APIs";
+    homepage = "https://github.com/PagerDuty/python-pagerduty";
+    changelog = "https://github.com/PagerDuty/python-pagerduty/blob/${finalAttrs.src.rev}/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b780fb3e49f1..579fa5fd854d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13369,6 +13369,8 @@ self: super: with self; {
 
   pagelabels = callPackage ../development/python-modules/pagelabels { };
 
+  pagerduty = callPackage ../development/python-modules/pagerduty { };
+
   paginate = callPackage ../development/python-modules/paginate { };
 
   paho-mqtt = callPackage ../development/python-modules/paho-mqtt/default.nix { };
