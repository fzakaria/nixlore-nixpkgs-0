From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydo: init at 0.17.0
Date: Wed, 08 Oct 2025 04:20:07 +0000
Message-ID: <449765.patch.e93b153b7d2c@nixpkgs.nixlore.dev>
In-Reply-To: <449765@nixpkgs.nixlore.dev>
References: <449765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449765/commits/e93b153b7d2cf7c4dfa64209369fdf3705d72a73
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homepage: https://github.com/digitalocean/pydo

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/pydo/default.nix           | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydo/default.nix

diff --git a/pkgs/development/python-modules/pydo/default.nix b/pkgs/development/python-modules/pydo/default.nix
new file mode 100644
index 000000000000..e578191af04c
--- /dev/null
+++ b/pkgs/development/python-modules/pydo/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  aioresponses,
+  azure-core,
+  azure-identity,
+  isodate,
+  msrest,
+  responses,
+  pytestCheckHook,
+  pytest-asyncio,
+}:
+
+buildPythonPackage rec {
+  pname = "pydo";
+  version = "0.17.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "digitalocean";
+    repo = "pydo";
+    tag = "v${version}";
+    hash = "sha256-Tge8geMR0aP/tUmsrGWdCUvA5tu6Y7KgZv4r5iRtRz8=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    aioresponses
+    azure-core
+    azure-identity
+    isodate
+    msrest
+    responses
+  ];
+
+  pythonImportsCheck = [ "pydo" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  # integration tests require hitting the live api with a
+  # digital ocean token
+  disabledTestPaths = [
+    "tests/integration/"
+  ];
+
+  meta = {
+    description = "Official DigitalOcean Client based on the DO OpenAPIv3 specification";
+    homepage = "https://github.com/digitalocean/pydo";
+    changelog = "https://github.com/digitalocean/pydo/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 69b61f580320..ab4ffb13bfdf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12896,6 +12896,8 @@ self: super: with self; {
 
   pydmd = callPackage ../development/python-modules/pydmd { };
 
+  pydo = callPackage ../development/python-modules/pydo { };
+
   pydocstyle = callPackage ../development/python-modules/pydocstyle { };
 
   pydocumentdb = callPackage ../development/python-modules/pydocumentdb { };
