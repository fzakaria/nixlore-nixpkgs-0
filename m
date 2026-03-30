From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.odsgenerator: init at 1.12.0
Date: Mon, 30 Mar 2026 10:31:29 +0000
Message-ID: <504955.patch.bf4e057ad840@nixpkgs.nixlore.dev>
In-Reply-To: <504955@nixpkgs.nixlore.dev>
References: <504955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504955/commits/bf4e057ad8409804f460fe7a2446a7460a30de58
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../python-modules/odsgenerator/default.nix   | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/odsgenerator/default.nix

diff --git a/pkgs/development/python-modules/odsgenerator/default.nix b/pkgs/development/python-modules/odsgenerator/default.nix
new file mode 100644
index 000000000000..8642be0be7ce
--- /dev/null
+++ b/pkgs/development/python-modules/odsgenerator/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  odfdo,
+  pyyaml,
+  uv-build,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "odsgenerator";
+  version = "1.12.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jdum";
+    repo = "odsgenerator";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FfwyqNI5Hz2Muoe/VWgQigea6D042UoRbXDV9GNV4w4=";
+  };
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    odfdo
+    pyyaml
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.0,<0.10.0" "uv_build"
+    substituteInPlace tests/test_cli.py \
+      --replace-fail '"odsgenerator"' "\"$out/bin/odsgenerator\""
+  '';
+
+  meta = {
+    description = "odsgenerator generates an ODF .ods file from json or yaml file";
+    homepage = "https://github.com/jdum/odsgenerator";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index afba0799f594..6d40aa76fcea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11355,6 +11355,8 @@ self: super: with self; {
 
   odp-amsterdam = callPackage ../development/python-modules/odp-amsterdam { };
 
+  odsgenerator = callPackage ../development/python-modules/odsgenerator { };
+
   oelint-data = callPackage ../development/python-modules/oelint-data { };
 
   oelint-parser = callPackage ../development/python-modules/oelint-parser { };
