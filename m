From: "Noon van der Silk" <noonsilk+-noonsilk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.dagster: init at 1.13.5
Date: Mon, 18 May 2026 14:45:53 +0000
Message-ID: <521607.patch.7e9750404f58@nixpkgs.nixlore.dev>
In-Reply-To: <521607@nixpkgs.nixlore.dev>
References: <521607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521607/commits/7e9750404f58c35752cee66c6f87ddfaa6041902
X-GitHub-Login: silky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cloud-native orchestrator for data pipelines.
---
 .../python-modules/dagster/default.nix        | 113 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 115 insertions(+)
 create mode 100644 pkgs/development/python-modules/dagster/default.nix

diff --git a/pkgs/development/python-modules/dagster/default.nix b/pkgs/development/python-modules/dagster/default.nix
new file mode 100644
index 000000000000..3d3497939dd1
--- /dev/null
+++ b/pkgs/development/python-modules/dagster/default.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  pythonOlder,
+
+  hatchling,
+
+  alembic,
+  antlr4-python3-runtime,
+  click,
+  coloredlogs,
+  dagster-pipes,
+  dagster-shared,
+  docstring-parser,
+  filelock,
+  grpcio,
+  grpcio-health-checking,
+  jinja2,
+  protobuf,
+  python-dotenv,
+  pytz,
+  requests,
+  rich,
+  six,
+  sqlalchemy,
+  structlog,
+  tabulate,
+  tomli,
+  toposort,
+  tqdm,
+  tzdata,
+  universal-pathlib,
+  watchdog,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dagster";
+  version = "1.13.5";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "dagster-io";
+    repo = "dagster";
+    tag = finalAttrs.version;
+    hash = "sha256-I/yve9ztaaV9AXnWkocFplgrhxCm6KI7bd/W9TawQOM=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/python_modules/dagster";
+
+  build-system = [ hatchling ];
+
+  # Upstream's caps are tighter than nixpkgs' current versions:
+  # coloredlogs<=14.0 (nixpkgs ships 15.x) and protobuf<7 (nixpkgs ships 7.x).
+  pythonRelaxDeps = [
+    "coloredlogs"
+    "protobuf"
+  ];
+
+  dependencies = [
+    alembic
+    antlr4-python3-runtime
+    click
+    coloredlogs
+    dagster-pipes
+    dagster-shared
+    docstring-parser
+    filelock
+    grpcio
+    grpcio-health-checking
+    jinja2
+    protobuf
+    python-dotenv
+    pytz
+    requests
+    rich
+    six
+    sqlalchemy
+    structlog
+    tabulate
+    tomli
+    toposort
+    tqdm
+    tzdata
+    universal-pathlib
+    watchdog
+  ];
+
+  # FIXME: upstream test suite needs a full monorepo checkout and many extras;
+  # rely on pythonImportsCheck for smoke testing.
+  doCheck = false;
+
+  pythonImportsCheck = [ "dagster" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
+
+  meta = {
+    description = "Cloud-native orchestrator for data pipelines";
+    homepage = "https://github.com/dagster-io/dagster";
+    changelog = "https://github.com/dagster-io/dagster/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ silky ];
+    mainProgram = "dagster";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 71291968410e..9a63d4faa8ec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3549,6 +3549,8 @@ self: super: with self; {
 
   daff = callPackage ../development/python-modules/daff { };
 
+  dagster = callPackage ../development/python-modules/dagster { };
+
   dagster-pipes = callPackage ../development/python-modules/dagster-pipes { };
 
   dagster-shared = callPackage ../development/python-modules/dagster-shared { };
