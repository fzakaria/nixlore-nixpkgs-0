From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.envinfopy: init at 0.2.0
Date: Fri, 17 Jul 2026 10:48:35 +0000
Message-ID: <542909.patch.7cd1c235d337@nixpkgs.nixlore.dev>
In-Reply-To: <542909@nixpkgs.nixlore.dev>
References: <542909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542909/commits/7cd1c235d337b1b41f9cc600c24c8f13e4026af3
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode <opencode/deepseek-v4-flash-free>
---
 .../python-modules/envinfopy/default.nix      | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/envinfopy/default.nix

diff --git a/pkgs/development/python-modules/envinfopy/default.nix b/pkgs/development/python-modules/envinfopy/default.nix
new file mode 100644
index 000000000000..0901a9b1608a
--- /dev/null
+++ b/pkgs/development/python-modules/envinfopy/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "envinfopy";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "thombashi";
+    repo = "envinfopy";
+    tag = "v${version}";
+    hash = "sha256-0T73lnQOMOX6jPMUHvtpTt8eTmJqZn2rOQ6bNKG3eno=";
+  };
+
+  build-system = [ setuptools ];
+
+  # envinfopy has no required runtime dependencies
+
+  pythonImportsCheck = [ "envinfopy" ];
+
+  meta = {
+    description = "Python library to get basic environment information";
+    homepage = "https://github.com/thombashi/envinfopy";
+    changelog = "https://github.com/thombashi/envinfopy/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yajo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c11af8254eb..f8d64855e162 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5731,6 +5731,8 @@ self: super: with self; {
 
   env-canada = callPackage ../development/python-modules/env-canada { };
 
+  envinfopy = callPackage ../development/python-modules/envinfopy { };
+
   environ-config = callPackage ../development/python-modules/environ-config { };
 
   environmental-override = callPackage ../development/python-modules/environmental-override { };
