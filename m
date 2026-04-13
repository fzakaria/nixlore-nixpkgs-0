From: "squat" <lserven@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fli: init at 0.8.4
Date: Mon, 13 Apr 2026 09:31:14 +0000
Message-ID: <509495.patch.0c3df06508aa@nixpkgs.nixlore.dev>
In-Reply-To: <509495@nixpkgs.nixlore.dev>
References: <509495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509495/commits/0c3df06508aa2ab717c6e950da291b03d802798e
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit introduces the `fli` package
(https://github.com/punitarani/fli), is a library and CLI to search for
flights on Google Flights.

Support for the MCP feature is intentionally left un-implemented because
a main dependency, `fastmcp`, is currently unsupported in nixpkgs at the
required major version v3. That will ideally come in a follow-up.
---
 pkgs/by-name/fl/fli/package.nix               |   1 +
 .../python-modules/fli/default.nix            | 100 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 103 insertions(+)
 create mode 100644 pkgs/by-name/fl/fli/package.nix
 create mode 100644 pkgs/development/python-modules/fli/default.nix

diff --git a/pkgs/by-name/fl/fli/package.nix b/pkgs/by-name/fl/fli/package.nix
new file mode 100644
index 000000000000..1e43a46cdb1d
--- /dev/null
+++ b/pkgs/by-name/fl/fli/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication fli
diff --git a/pkgs/development/python-modules/fli/default.nix b/pkgs/development/python-modules/fli/default.nix
new file mode 100644
index 000000000000..7efd9bbf4954
--- /dev/null
+++ b/pkgs/development/python-modules/fli/default.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  buildPythonPackage,
+  installShellFiles,
+  pytestCheckHook,
+  babel,
+  curl-cffi,
+  hatchling,
+  httpx,
+  plotext,
+  pydantic,
+  python-dotenv,
+  ratelimit,
+  stdenv,
+  tenacity,
+  typer,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "flights";
+  version = "0.8.4";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "punitarani";
+    repo = "fli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-57eAtCUXuFmOizLPliI5YVj9ZHJPL7AzxpFAU6K2lDs=";
+  };
+
+  patches = [
+    # Fix regression in shell completion generation.
+    (fetchpatch {
+      # This commit has been submitted in a PR to the upstream repo: https://github.com/punitarani/fli/pull/130.
+      url = "https://github.com/punitarani/fli/commit/54af7b4f8bcbc85464383d525947e103ad3a7ec7.patch";
+      hash = "sha256-8NNRg/COpm0VURwKQZU87trarrfBgX21+TXexKdPLzM=";
+    })
+  ];
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    babel
+    curl-cffi
+    httpx
+    plotext
+    pydantic
+    python-dotenv
+    ratelimit
+    tenacity
+    typer
+  ];
+
+  pythonImportsCheck = [ "fli" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall =
+    lib.optionalString
+      (
+        # Required to avoid breaking cross builds
+        (stdenv.buildPlatform.canExecute stdenv.hostPlatform)
+
+        # Shell  not supported.
+        # ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/...-python3.14-flights-0.8.4/share/bash-completion/completions/fli.bash' does not exist or has zero size
+        || stdenv.hostPlatform.isDarwin
+      )
+      ''
+        installShellCompletion --cmd fli \
+          --bash <($out/bin/fli --show-completion bash) \
+          --fish <($out/bin/fli --show-completion fish) \
+          --zsh <($out/bin/fli --show-completion zsh)
+      '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # Tests under tests/mcp require fastmcp v3, which nixpkgs does not yet have.
+    "tests/mcp"
+    # Tests under tests/search execute real searches and require the network.
+    "tests/search"
+  ];
+
+  meta = {
+    description = "Google Flights MCP and Python Library";
+    homepage = "https://github.com/punitarani/fli";
+    changelog = "https://github.com/punitarani/fli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ squat ];
+    mainProgram = "fli";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 19766c3d076b..13f338d0e986 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5775,6 +5775,8 @@ self: super: with self; {
 
   flexparser = callPackage ../development/python-modules/flexparser { };
 
+  fli = callPackage ../development/python-modules/fli { };
+
   flickrapi = callPackage ../development/python-modules/flickrapi { };
 
   flipr-api = callPackage ../development/python-modules/flipr-api { };
