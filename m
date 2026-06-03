From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.ida-settings: init at 3.4.1
Date: Wed, 03 Jun 2026 14:42:48 +0000
Message-ID: <527591.patch.b37656cd6afd@nixpkgs.nixlore.dev>
In-Reply-To: <527591@nixpkgs.nixlore.dev>
References: <527591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527591/commits/b37656cd6afd4bc82f2483da57078eea0462c21e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetch and set configuration values for IDA Plugins

https://github.com/williballenthin/ida-settings
---
 .../python-modules/ida-settings/default.nix   | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/ida-settings/default.nix

diff --git a/pkgs/development/python-modules/ida-settings/default.nix b/pkgs/development/python-modules/ida-settings/default.nix
new file mode 100644
index 000000000000..609090e45e7e
--- /dev/null
+++ b/pkgs/development/python-modules/ida-settings/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  uv-build,
+  ida-hcli,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ida-settings";
+  version = "3.4.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "williballenthin";
+    repo = "ida-settings";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YPkJ/yn7ZmEYZJART6oFLO7zIqzgPl2XCq5RfXasFV0=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.8.6,<0.9.0" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [ ida-hcli ];
+
+  pythonImportsCheck = [ "ida_settings" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fetch and set configuration values for IDA Plugins";
+    homepage = "https://github.com/williballenthin/ida-settings";
+    changelog = "https://github.com/williballenthin/ida-settings/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ef5734a6bd4a..5657b4020b3a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7497,6 +7497,8 @@ self: super: with self; {
 
   ida-hcli = callPackage ../development/python-modules/ida-hcli { };
 
+  ida-settings = callPackage ../development/python-modules/ida-settings { };
+
   idapro = callPackage ../development/python-modules/idapro { };
 
   idasen = callPackage ../development/python-modules/idasen { };
