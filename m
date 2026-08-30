From: "mdask" <me@mdask.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ariadne-codegen: init at 0.19.0
Date: Sun, 30 Aug 2026 18:43:49 +0000
Message-ID: <558131.patch.3ff012a8c477@nixpkgs.nixlore.dev>
In-Reply-To: <558131@nixpkgs.nixlore.dev>
References: <558131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558131/commits/3ff012a8c477a3c82387026d34815b34ce7d366b
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- pythonRelaxDeps for ruff: upstream pins <0.16.0, but only invokes
  it via stable, basic CLI flags; verified against nixpkgs' ruff
  (0.16.4).
- pyprojectVersionPatchHook: __about__.py ships an unbumped
  placeholder version that upstream's own CI/CD overwrites at
  release time.

Assisted-by: Claude Code (Sonnet 5)
---
 .../ariadne-codegen/default.nix               | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/ariadne-codegen/default.nix

diff --git a/pkgs/development/python-modules/ariadne-codegen/default.nix b/pkgs/development/python-modules/ariadne-codegen/default.nix
new file mode 100644
index 000000000000..b6a0824b6fb5
--- /dev/null
+++ b/pkgs/development/python-modules/ariadne-codegen/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  hatchling,
+  pyprojectVersionPatchHook,
+  click,
+  graphql-core,
+  toml,
+  httpx,
+  pydantic,
+  ruff,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-httpx,
+  pytest-mock,
+  ariadne,
+  freezegun,
+  requests-toolbelt,
+  opentelemetry-api,
+  websockets,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "ariadne-codegen";
+  version = "0.19.0";
+  pyproject = true;
+  src = fetchFromGitHub {
+    owner = "mirumee";
+    repo = "ariadne-codegen";
+    tag = finalAttrs.version;
+    hash = "sha256-IAIZD9kquEOKKfpoaGWwFlCYD1MalTcYhNUIQpMofZI=";
+  };
+
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
+  dependencies = [
+    click
+    graphql-core
+    toml
+    httpx
+    pydantic
+    ruff
+  ];
+
+  pythonRelaxDeps = [ "ruff" ];
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-httpx
+    pytest-mock
+    ariadne
+    freezegun
+    requests-toolbelt
+    opentelemetry-api
+    websockets
+  ];
+
+  disabledTests = [
+    # Expected output was generated with graphql-core 3.2.11 (per uv.lock);
+    # nixpkgs' older graphql-core 3.2.x omits some directive locations
+    "test_main_generates_correct_schema_file"
+  ];
+
+  pythonImportCheck = true;
+  meta = {
+    description = "Generate fully typed GraphQL client from schema, queries and mutations";
+    homepage = "https://github.com/mirumee/ariadne-codegen";
+    changelog = "https://github.com/mirumee/ariadne-codegen/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ mhdask ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0cc1b6e500e4..76f4dff9822d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1323,6 +1323,8 @@ self: super: with self; {
 
   ariadne = callPackage ../development/python-modules/ariadne { };
 
+  ariadne-codegen = callPackage ../development/python-modules/ariadne-codegen { };
+
   arpeggio = callPackage ../development/python-modules/arpeggio { };
 
   arpy = callPackage ../development/python-modules/arpy { };
