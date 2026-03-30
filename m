From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.odsparsator: init at 1.14.0
Date: Mon, 30 Mar 2026 10:31:30 +0000
Message-ID: <504955.patch.0dd3bfc74f3b@nixpkgs.nixlore.dev>
In-Reply-To: <504955@nixpkgs.nixlore.dev>
References: <504955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504955/commits/0dd3bfc74f3b8d8a1b2b5963fd758f263421b9a0
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../python-modules/odsparsator/default.nix    | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/odsparsator/default.nix

diff --git a/pkgs/development/python-modules/odsparsator/default.nix b/pkgs/development/python-modules/odsparsator/default.nix
new file mode 100644
index 000000000000..e07cf0d6f22f
--- /dev/null
+++ b/pkgs/development/python-modules/odsparsator/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  odfdo,
+  uv-build,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "odsparsator";
+  version = "1.14.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jdum";
+    repo = "odsparsator";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DpVWkspaZYYJHGYOrLte4JevH25xRzu38M2+QdFG22M=";
+  };
+
+  build-system = [ uv-build ];
+
+  dependencies = [ odfdo ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.0,<0.10.0" "uv_build"
+    substituteInPlace tests/test_cli.py \
+      --replace-fail '"odsparsator"' "\"$out/bin/odsparsator\""
+  '';
+
+  meta = {
+    description = "Generate a json file from an OpenDocument Format .ods file";
+    homepage = "https://github.com/jdum/odsparsator";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6d40aa76fcea..d2ecf5c7b249 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11357,6 +11357,8 @@ self: super: with self; {
 
   odsgenerator = callPackage ../development/python-modules/odsgenerator { };
 
+  odsparsator = callPackage ../development/python-modules/odsparsator { };
+
   oelint-data = callPackage ../development/python-modules/oelint-data { };
 
   oelint-parser = callPackage ../development/python-modules/oelint-parser { };
