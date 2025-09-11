From: "Gregor Grigorjan" <gregor.grigorjan@gamesglobal.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jiratui: init at 1.1.0
Date: Thu, 11 Sep 2025 12:51:48 +0000
Message-ID: <442025.patch.5c877f727e1e@nixpkgs.nixlore.dev>
In-Reply-To: <442025@nixpkgs.nixlore.dev>
References: <442025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442025/commits/5c877f727e1e295cd8d896bca8c8b9815f0bb5ed
X-GitHub-Login: gekoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 pkgs/by-name/ji/jiratui/package.nix           | 48 +++++++++++++++++++
 .../pydantic-settings/default.nix             |  5 ++
 3 files changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/ji/jiratui/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 23700f6ede6e..e21367d4fe7d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9190,6 +9190,12 @@
     githubId = 34658064;
     name = "Grace Dinh";
   };
+  gekoke = {
+    email = "nixpkgs@grigorjan.net";
+    github = "gekoke";
+    githubId = 63151928;
+    name = "Gregor Grigorjan";
+  };
   geluk = {
     email = "johan+nix@geluk.io";
     github = "geluk";
diff --git a/pkgs/by-name/ji/jiratui/package.nix b/pkgs/by-name/ji/jiratui/package.nix
new file mode 100644
index 000000000000..f6774850490a
--- /dev/null
+++ b/pkgs/by-name/ji/jiratui/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "jiratui";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "whyisdifficult";
+    repo = "jiratui";
+    tag = "v${version}";
+    hash = "sha256-fzbZ0UIGDRM/NJtkojAVNvIATIzpPz7vQu+BmqFqVVM=";
+  };
+
+  build-system = [
+    python3Packages.uv-build
+  ];
+
+  dependencies = builtins.attrValues {
+    inherit (python3Packages)
+      click
+      httpx
+      pydantic-settings
+      python-dateutil
+      python-json-logger
+      textual
+      xdg-base-dirs
+      ;
+    inherit (python3Packages.pydantic-settings.optional-dependencies) yaml;
+    inherit (python3Packages.textual.optional-dependencies) syntax;
+  };
+
+  pythonRelaxDeps = [
+    # click>=8.2.1 not satisfied by version 8.1.8
+    "click"
+  ];
+
+  meta = {
+    description = "Textual User Interface for interacting with Atlassian Jira from your shell";
+    homepage = "https://github.com/whyisdifficult/jiratui";
+    license = lib.licenses.mit;
+    mainProgram = "jiratui";
+    maintainers = [ lib.maintainers.gekoke ];
+  };
+}
diff --git a/pkgs/development/python-modules/pydantic-settings/default.nix b/pkgs/development/python-modules/pydantic-settings/default.nix
index cf0144cf7368..34ff9de383cc 100644
--- a/pkgs/development/python-modules/pydantic-settings/default.nix
+++ b/pkgs/development/python-modules/pydantic-settings/default.nix
@@ -9,6 +9,7 @@
   pytestCheckHook,
   pytest-examples,
   pytest-mock,
+  pyyaml,
 }:
 
 let
@@ -33,6 +34,10 @@ let
       python-dotenv
     ];
 
+    optional-dependencies = {
+      yaml = [ pyyaml ];
+    };
+
     pythonImportsCheck = [ "pydantic_settings" ];
 
     nativeCheckInputs = [
