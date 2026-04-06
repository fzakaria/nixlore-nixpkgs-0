From: "philip-730" <philip.amendolia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.senzu: init at 0.3.1
Date: Mon, 06 Apr 2026 05:39:56 +0000
Message-ID: <507179.patch.9430f7d22bb8@nixpkgs.nixlore.dev>
In-Reply-To: <507179@nixpkgs.nixlore.dev>
References: <507179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507179/commits/9430f7d22bb88b08b891554c432582e0ff2badb4
X-GitHub-Login: philip-730
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/senzu/default.nix          | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/senzu/default.nix

diff --git a/pkgs/development/python-modules/senzu/default.nix b/pkgs/development/python-modules/senzu/default.nix
new file mode 100644
index 000000000000..d524bfef11fc
--- /dev/null
+++ b/pkgs/development/python-modules/senzu/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  google-cloud-secret-manager,
+  pydantic-settings,
+  python-dotenv,
+  rich,
+  toml,
+  typer,
+  pytestCheckHook,
+  pytest-mock,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "senzu";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-NQogzZ5xgyhFKC3wjcrgmbmonQ2SIGBBRxC+hIHusm0=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    google-cloud-secret-manager
+    pydantic-settings
+    python-dotenv
+    rich
+    toml
+    typer
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-mock
+  ];
+
+  pythonImportsCheck = [ "senzu" ];
+
+  meta = {
+    description = "Secret env sync for GCP teams";
+    homepage = "https://github.com/philip-730/senzu";
+    changelog = "https://github.com/philip-730/senzu/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philip-730 ];
+    mainProgram = "senzu";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9d95e78532db..b43b2df7ffb6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17479,6 +17479,8 @@ self: super: with self; {
 
   sentry-sdk = callPackage ../development/python-modules/sentry-sdk/default.nix { };
 
+  senzu = callPackage ../development/python-modules/senzu { };
+
   sepaxml = callPackage ../development/python-modules/sepaxml { };
 
   seqdiag = callPackage ../development/python-modules/seqdiag { };
