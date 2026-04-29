From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] textual-fspicker: init at 1.0.0
Date: Wed, 29 Apr 2026 21:30:22 +0000
Message-ID: <514866.patch.429d98bb9fef@nixpkgs.nixlore.dev>
In-Reply-To: <514866@nixpkgs.nixlore.dev>
References: <514866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514866/commits/429d98bb9fef820b9d68323609a498fc73565b50
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../textual-fspicker/default.nix              | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/textual-fspicker/default.nix

diff --git a/pkgs/development/python-modules/textual-fspicker/default.nix b/pkgs/development/python-modules/textual-fspicker/default.nix
new file mode 100644
index 000000000000..cefd8afc4060
--- /dev/null
+++ b/pkgs/development/python-modules/textual-fspicker/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  uv-build,
+  textual,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "textual-fspicker";
+  version = "1.0.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) version;
+    pname = "textual_fspicker";
+    hash = "sha256-RiYI2+ahTt/2efxhFq3c8oj0p5+OT//SQPnOLKr55lU=";
+  };
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    textual
+  ];
+
+  pythonImportsCheck = [ "textual_fspicker" ];
+
+  meta = {
+    description = "A Textual widget library for picking things in the filesystem";
+    homepage = "https://github.com/davep/textual-fspicker";
+    changelog = "https://github.com/davep/textual-fspicker/blob/v${finalAttrs.version}/ChangeLog.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kybe236 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d66783552dc8..2edec29fe935 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19315,6 +19315,8 @@ self: super: with self; {
 
   textual-fastdatatable = callPackage ../development/python-modules/textual-fastdatatable { };
 
+  textual-fspicker = callPackage ../development/python-modules/textual-fspicker { };
+
   textual-image = callPackage ../development/python-modules/textual-image { };
 
   textual-plotext = callPackage ../development/python-modules/textual-plotext { };
