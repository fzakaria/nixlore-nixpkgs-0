From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.tlmviewer: init at 0.0.14
Date: Thu, 20 Aug 2026 11:33:50 +0000
Message-ID: <554670.patch.bcb735637a1c@nixpkgs.nixlore.dev>
In-Reply-To: <554670@nixpkgs.nixlore.dev>
References: <554670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554670/commits/bcb735637a1ca3e0db559b6fd4f6d9c6200a952c
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tlmviewer/default.nix      | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/tlmviewer/default.nix

diff --git a/pkgs/development/python-modules/tlmviewer/default.nix b/pkgs/development/python-modules/tlmviewer/default.nix
new file mode 100644
index 000000000000..26235d5d31fc
--- /dev/null
+++ b/pkgs/development/python-modules/tlmviewer/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  torchlensmaker,
+
+  # build-system
+  uv-build,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "tlmviewer";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  inherit (torchlensmaker)
+    version
+    src
+    ;
+
+  sourceRoot = "${finalAttrs.src.name}/tlmviewer-python";
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.10.9,<0.11.0" "uv_build"
+  '';
+
+  build-system = [
+    uv-build
+  ];
+
+  pythonImportsCheck = [
+    "tlmviewer"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Require connection to tlmserver (http://127.0.0.1:8765/push)
+    # TODO: package tlmserver?
+    "test_push_raises_connection_refused_when_unreachable"
+    "test_allow_fail_silences_http_error"
+    "test_allow_fail_not_set_still_raises"
+  ];
+
+  meta = {
+    description = "3D optical scene viewer for torchlensmaker";
+
+    inherit (torchlensmaker.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      teams
+      ;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5b2fe8ec4607..99f7acc44c1e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20733,6 +20733,8 @@ self: super: with self; {
 
   tlds = callPackage ../development/python-modules/tlds { };
 
+  tlmviewer = callPackage ../development/python-modules/tlmviewer { };
+
   tlparse = callPackage ../development/python-modules/tlparse { };
 
   tls-client = callPackage ../development/python-modules/tls-client { };
