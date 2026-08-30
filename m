From: "mdask" <me@mdask.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lunr: init at 0.8.0
Date: Sun, 30 Aug 2026 14:07:53 +0000
Message-ID: <558050.patch.5130198bfbe9@nixpkgs.nixlore.dev>
In-Reply-To: <558050@nixpkgs.nixlore.dev>
References: <558050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558050/commits/5130198bfbe96736329520ba8f9a4b97264b1475
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Sonnet 5)
---
 .../python-modules/lunr/default.nix           | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/lunr/default.nix

diff --git a/pkgs/development/python-modules/lunr/default.nix b/pkgs/development/python-modules/lunr/default.nix
new file mode 100644
index 000000000000..41d866a9d0db
--- /dev/null
+++ b/pkgs/development/python-modules/lunr/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  hatchling,
+  hatch-fancy-pypi-readme,
+  nltk,
+  nltk-data,
+  pytestCheckHook,
+  pytest-timeout,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "lunr";
+  version = "0.8.0";
+  pyproject = true;
+  __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "yeraydiazdiaz";
+    repo = "lunr.py";
+    tag = finalAttrs.version;
+    hash = "sha256-47gLvelEiPuOC/OvQBy+Es1zCt+NfdC0AFTISviHn6k=";
+  };
+
+  build-system = [
+    hatch-fancy-pypi-readme
+    hatchling
+  ];
+
+  optional-dependencies = {
+    languages = [ nltk ];
+  };
+
+  preCheck = ''
+    export NLTK_DATA=${nltk-data.stopwords}
+  '';
+
+  disabledTestMarks = [
+    # Compare against lunr.js; require node and npm dependencies
+    "acceptance"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-timeout
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.languages;
+
+  pythonImportsCheck = [ "lunr" ];
+  meta = {
+    description = "Python implementation of Lunr.js";
+    homepage = "https://github.com/yeraydiazdiaz/lunr.py";
+    changelog = "https://github.com/yeraydiazdiaz/lunr.py/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mhdask ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28cdeb8e54ac..82c492168272 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10279,6 +10279,8 @@ self: super: with self; {
 
   lunatone-rest-api-client = callPackage ../development/python-modules/lunatone-rest-api-client { };
 
+  lunr = callPackage ../development/python-modules/lunr { };
+
   lupa = callPackage ../development/python-modules/lupa { };
 
   lupupy = callPackage ../development/python-modules/lupupy { };
