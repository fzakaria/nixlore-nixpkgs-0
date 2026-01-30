From: "Jasper Chan" <jasperchan515@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] inventree-part-import: init at 1.9.2
Date: Fri, 30 Jan 2026 22:04:22 +0000
Message-ID: <485482.patch.0a4ab3ac2934@nixpkgs.nixlore.dev>
In-Reply-To: <485482@nixpkgs.nixlore.dev>
References: <485482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485482/commits/0a4ab3ac29346f7538ce3f4130dac9aacbf4b81b
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../in/inventree-part-import/package.nix      | 76 +++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/in/inventree-part-import/package.nix

diff --git a/pkgs/by-name/in/inventree-part-import/package.nix b/pkgs/by-name/in/inventree-part-import/package.nix
new file mode 100644
index 000000000000..d673e1d2bb95
--- /dev/null
+++ b/pkgs/by-name/in/inventree-part-import/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+
+  # tests
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "inventree-part-import";
+  version = "1.9.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "30350n";
+    repo = "inventree-part-import";
+    tag = finalAttrs.version;
+    hash = "sha256-EzPojJNFTptqxIeGuqbA2ZlcTmj1BI6IUcOeld64apk=";
+  };
+
+  # Tests have not been updated to use the new class name
+  postPatch = ''
+    substituteInPlace tests/test_cli.py \
+      --replace-fail "ParameterTemplate" "PartParameterTemplate"
+  '';
+
+  build-system = with python3Packages; [
+    hatchling
+  ];
+
+  dependencies = with python3Packages; [
+    beautifulsoup4
+    browser-cookie3
+    click
+    cutie
+    error-helper
+    fake-useragent
+    inventree
+    isocodes
+    mouser
+    platformdirs
+    pyyaml
+    requests
+    requests-oauthlib
+    tablib
+    thefuzz
+  ];
+
+  pytestImportsCheck = [ "inventree_part_import" ];
+
+  nativeCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ]
+  ++ (with python3Packages; [
+    pytestCheckHook
+  ]);
+
+  disabledTests = [
+    # Requires access to inventree server
+    "setup_categories"
+  ];
+
+  meta = {
+    description = "CLI to import parts from suppliers like DigiKey, LCSC, Mouser, etc. to InvenTree";
+    mainProgram = "inventree-part-import";
+    homepage = "https://github.com/30350n/inventree-part-import";
+    changelog = "https://github.com/30350n/inventree-part-import/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      gigahawk
+    ];
+  };
+})
