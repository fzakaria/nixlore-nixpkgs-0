From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typer-di: init at 0.1.5
Date: Wed, 19 Aug 2026 14:07:10 +0000
Message-ID: <554314.patch.7f8ff8c9790d@nixpkgs.nixlore.dev>
In-Reply-To: <554314@nixpkgs.nixlore.dev>
References: <554314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554314/commits/7f8ff8c9790dcc2df43ebf22454f1fb26ba51a2e
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/typer-di/default.nix       | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/typer-di/default.nix

diff --git a/pkgs/development/python-modules/typer-di/default.nix b/pkgs/development/python-modules/typer-di/default.nix
new file mode 100644
index 000000000000..55210b3a7263
--- /dev/null
+++ b/pkgs/development/python-modules/typer-di/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  typer,
+
+  # test dependencies
+  pytest-cov-stub,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "typer-di";
+  version = "0.1.5";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "greendwin";
+    repo = "typer_di";
+    rev = "7faca500976dc04afeb4430be570ef1179e7470c"; # v0.1.5
+    hash = "sha256-R4SsdAvwMvO/Jnhlr+xOYWyYtTu0sVTzz/OY0xa61Es=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "typer-slim" "typer"
+  '';
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ typer ];
+
+  pythonImportsCheck = [ "typer_di" ];
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/greendwin/typer_di/tree/${finalAttrs.src.rev}#release-notes";
+    description = "Extension for typer for dependency injection like in FastAPI";
+    homepage = "https://github.com/greendwin/typer_di";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      de11n
+      despsyched
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 40bd6a15967c..bc4b9c2f7cb5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21252,6 +21252,8 @@ self: super: with self; {
 
   typer-config = callPackage ../development/python-modules/typer-config { };
 
+  typer-di = callPackage ../development/python-modules/typer-di { };
+
   typer-injector = callPackage ../development/python-modules/typer-injector { };
 
   typer-shell = callPackage ../development/python-modules/typer-shell { };
