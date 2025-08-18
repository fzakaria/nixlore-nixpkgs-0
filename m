From: "Jamer Rebolledo" <jamerrq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stockfish: init at 5.2.0
Date: Mon, 18 Aug 2025 03:22:05 +0000
Message-ID: <434628.patch.1fda5e9b9d31@nixpkgs.nixlore.dev>
In-Reply-To: <434628@nixpkgs.nixlore.dev>
References: <434628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434628/commits/1fda5e9b9d316e71624f92660892fa20e730356e
X-GitHub-Login: jamerrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wraps the Stockfish chess engine for use from Python.

The test suite is only published in the GitHub repository and not in the
PyPI sdist, so the source is fetched from GitHub in order to run it.

The two remaining_time tests are skipped: they search with a wall-clock
time budget, so the move the engine settles on depends on how fast the
builder is.

Assisted-by: Claude Opus 4.5
---
 .../python-modules/stockfish/default.nix      | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/stockfish/default.nix

diff --git a/pkgs/development/python-modules/stockfish/default.nix b/pkgs/development/python-modules/stockfish/default.nix
new file mode 100644
index 000000000000..7f8f412ddce1
--- /dev/null
+++ b/pkgs/development/python-modules/stockfish/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  stockfish,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "stockfish";
+  version = "5.2.0";
+  pyproject = true;
+
+  # The PyPI sdist does not ship the test suite
+  src = fetchFromGitHub {
+    owner = "py-stockfish";
+    repo = "stockfish";
+    tag = finalAttrs.version;
+    hash = "sha256-YdT7O00U9V7zEwIqDdwQ+FSL6xu/7lAXj53aT4IldEQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    stockfish
+  ];
+
+  # Upstream enables coverage reporting through addopts, which is not useful here
+  pytestFlags = [
+    "-o"
+    "addopts="
+  ];
+
+  disabledTests = [
+    # These search with a wall-clock time budget, so the move they settle on
+    # depends on how fast the machine is
+    # https://github.com/py-stockfish/stockfish/issues/17
+    "test_get_best_move_remaining_time_first_move"
+    "test_get_best_move_remaining_time_not_first_move"
+  ];
+
+  pythonImportsCheck = [ "stockfish" ];
+
+  meta = {
+    description = "Integrates the Stockfish chess engine with Python";
+    homepage = "https://github.com/py-stockfish/stockfish";
+    changelog = "https://github.com/py-stockfish/stockfish/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jamerrq ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 560585ddbb5c..ad11733dd3da 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19929,6 +19929,8 @@ self: super: with self; {
 
   stm32loader = callPackage ../development/python-modules/stm32loader { };
 
+  stockfish = callPackage ../development/python-modules/stockfish { inherit (pkgs) stockfish; };
+
   stomp-py = callPackage ../development/python-modules/stomp-py { };
 
   stone = callPackage ../development/python-modules/stone { };
