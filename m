From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apm-cli: init at 0.15.0
Date: Tue, 19 May 2026 07:00:57 +0000
Message-ID: <521837.patch.a2ac6622e2a9@nixpkgs.nixlore.dev>
In-Reply-To: <521837@nixpkgs.nixlore.dev>
References: <521837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521837/commits/a2ac6622e2a9cde9d1f5b74bbabaeca02ae6e043
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apm-cli/package.nix | 77 +++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/ap/apm-cli/package.nix

diff --git a/pkgs/by-name/ap/apm-cli/package.nix b/pkgs/by-name/ap/apm-cli/package.nix
new file mode 100644
index 000000000000..d7bb92755741
--- /dev/null
+++ b/pkgs/by-name/ap/apm-cli/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "apm-cli";
+  version = "0.15.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "apm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xKY1ESX683uFqfiLqAK2ALpO+2NYs6ecqa4S639c1+k=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"llm-github-models>=0.1.0",' ""
+  '';
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    click
+    colorama
+    filelock
+    gitpython
+    llm
+    # Not in nixpkgs and the game is not worth the candle for this package.
+    # llm-github-models
+    python-frontmatter
+    pyyaml
+    requests
+    rich
+    rich-click
+    ruamel-yaml
+    toml
+    tomli
+    watchdog
+  ];
+
+  optional-dependencies = with python3Packages; {
+    build = [
+      pyinstaller
+    ];
+    dev = [
+      jsonschema
+      mypy
+      pylint
+      pytest
+      pytest-cov
+      pytest-split
+      pytest-xdist
+      ruff
+    ];
+  };
+
+  pythonImportsCheck = [
+    "apm_cli"
+  ];
+
+  meta = {
+    description = "Agent Package Manager";
+    homepage = "https://github.com/microsoft/apm";
+    changelog = "https://github.com/microsoft/apm/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "apm-cli";
+  };
+})
