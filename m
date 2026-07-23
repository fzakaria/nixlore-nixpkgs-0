From: "Caspersonn" <lucakasper8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.marklas: init at 0.8.6
Date: Thu, 23 Jul 2026 13:17:17 +0000
Message-ID: <544855.patch.af0e77dbc756@nixpkgs.nixlore.dev>
In-Reply-To: <544855@nixpkgs.nixlore.dev>
References: <544855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544855/commits/af0e77dbc756f2495c1cfe8a72e087c347cb9858
X-GitHub-Login: Caspersonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/marklas/default.nix        | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/marklas/default.nix

diff --git a/pkgs/development/python-modules/marklas/default.nix b/pkgs/development/python-modules/marklas/default.nix
new file mode 100644
index 000000000000..95722dc6a613
--- /dev/null
+++ b/pkgs/development/python-modules/marklas/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  uv-build,
+
+  # dependencies
+  mistune,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "marklas";
+  version = "0.8.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "byExist";
+    repo = "marklas";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vzjU1a/uWho9SpPO7RC3fgs3iXnh8BD3uCLTnZge2Po=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.9.21,<0.10.0" "uv_build>=0.9.21"
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [ mistune ];
+
+  pythonImportsCheck = [ "marklas" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Bidirectional converter between GitHub Flavored Markdown and Atlassian Document Format";
+    homepage = "https://github.com/byExist/marklas";
+    changelog = "https://github.com/byExist/marklas/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ caspersonn ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 78a390a9fdd2..e93b5e3dae74 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10119,6 +10119,8 @@ self: super: with self; {
 
   markitdown = callPackage ../development/python-modules/markitdown { };
 
+  marklas = callPackage ../development/python-modules/marklas { };
+
   marko = callPackage ../development/python-modules/marko { };
 
   markuppy = callPackage ../development/python-modules/markuppy { };
