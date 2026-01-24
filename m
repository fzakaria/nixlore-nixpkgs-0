From: "qb114514" <GNUqb114514@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.foundrytools-cli: init at 2.0.4
Date: Sat, 24 Jan 2026 11:17:06 +0000
Message-ID: <483334.patch.ee35a86a83f5@nixpkgs.nixlore.dev>
In-Reply-To: <483334@nixpkgs.nixlore.dev>
References: <483334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483334/commits/ee35a86a83f563073ca1df97f8f40185317fa792
X-GitHub-Login: GNUqb114514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has a newer version, but it can't be packed since one of
its dependencies, uv-build, is too old.
---
 .../foundrytools-cli/default.nix              | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/foundrytools-cli/default.nix

diff --git a/pkgs/development/python-modules/foundrytools-cli/default.nix b/pkgs/development/python-modules/foundrytools-cli/default.nix
new file mode 100644
index 000000000000..590f2f39abf1
--- /dev/null
+++ b/pkgs/development/python-modules/foundrytools-cli/default.nix
@@ -0,0 +1,45 @@
+{
+  buildPythonPackage,
+  click,
+  foundrytools,
+  loguru,
+  pathvalidate,
+  rich,
+  lib,
+  uv,
+  uv-build,
+  wheel,
+  fetchPypi,
+}:
+buildPythonPackage rec {
+  pname = "foundrytools_cli";
+  version = "2.0.4";
+  pyproject = true;
+
+  nativeBuildInputs = [
+    uv
+    uv-build
+    wheel
+  ];
+
+  propagatedBuildInputs = [
+    click
+    foundrytools
+    loguru
+    pathvalidate
+    rich
+  ];
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-gmt4GqRPs4y+CjofaBPuwaSUAZkDMMC3NpXA4x+pfuQ=";
+  };
+  meta = {
+    description = "A set of command line tools to inspect, manipulate and convert font files";
+    homepage = "https://github.com/ftCLI/FoundryTools-CLI";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      qb114514
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e983e3b68d6c..f8af18a115e0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5785,6 +5785,8 @@ self: super: with self; {
 
   foundrytools = callPackage ../development/python-modules/foundrytools { };
 
+  foundrytools-cli = callPackage ../development/python-modules/foundrytools-cli { };
+
   fountains = callPackage ../development/python-modules/fountains { };
 
   foxdot = callPackage ../development/python-modules/foxdot { };
