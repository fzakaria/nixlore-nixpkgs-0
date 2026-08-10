From: "Victor Nova" <lostfreeman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.autoinject: init at 2.0.0
Date: Mon, 10 Aug 2026 17:32:58 +0000
Message-ID: <551208.patch.5ac672005afb@nixpkgs.nixlore.dev>
In-Reply-To: <551208@nixpkgs.nixlore.dev>
References: <551208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551208/commits/5ac672005afbd08f454f3103803c390dbfd412c1
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/autoinject/default.nix     | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/autoinject/default.nix

diff --git a/pkgs/development/python-modules/autoinject/default.nix b/pkgs/development/python-modules/autoinject/default.nix
new file mode 100644
index 000000000000..467f798752ab
--- /dev/null
+++ b/pkgs/development/python-modules/autoinject/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  python,
+  pythonOlder,
+  runCommand,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "autoinject";
+  version = "2.0.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "turnbullerin";
+    repo = "autoinject";
+    # Upstream does not tag releases.
+    rev = "9d29a307ce1ef331e8ded5f8161d0ed2c29cf67e";
+    hash = "sha256-uCUMHNaSwl3/6MeIc1Ztz/2zNTxQQlAbH+GZKm3fynw=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "autoinject" ];
+
+  passthru.tests.integration =
+    runCommand "${finalAttrs.pname}-integration-test"
+      {
+        nativeBuildInputs = [
+          (python.withPackages (_: [ finalAttrs.finalPackage ]))
+        ];
+      }
+      ''
+        python - <<'PY'
+        from autoinject import InjectionManager
+
+        injector = InjectionManager()
+
+        @injector.injectable
+        class Service:
+            value = "injected"
+
+        class Client:
+            @injector.inject
+            def __init__(self, service: Service):
+                self.service = service
+
+        assert Client().service.value == "injected"
+        PY
+
+        touch "$out"
+      '';
+
+  meta = {
+    changelog = "https://github.com/turnbullerin/autoinject/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    description = "Dependency injection framework for Python";
+    homepage = "https://github.com/turnbullerin/autoinject";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lostmsu ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9cb0c73e428..4a448fa92cbb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1613,6 +1613,8 @@ self: super: with self; {
 
   autograd-gamma = callPackage ../development/python-modules/autograd-gamma { };
 
+  autoinject = callPackage ../development/python-modules/autoinject { };
+
   autoit-ripper = callPackage ../development/python-modules/autoit-ripper { };
 
   autologging = callPackage ../development/python-modules/autologging { };
