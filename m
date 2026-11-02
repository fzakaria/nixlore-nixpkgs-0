From: "Simon Shine" <simon@simonshine.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tavily-python: init at 0.8.5
Date: Mon, 02 Nov 2026 05:42:20 +0000
Message-ID: <582097.patch.4bb4dddc78aa@nixpkgs.nixlore.dev>
In-Reply-To: <582097@nixpkgs.nixlore.dev>
References: <582097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582097/commits/4bb4dddc78aa8efc1fd2d020583844c3c23e490d
X-GitHub-Login: sshine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tavily-python/default.nix  | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/tavily-python/default.nix

diff --git a/pkgs/development/python-modules/tavily-python/default.nix b/pkgs/development/python-modules/tavily-python/default.nix
new file mode 100644
index 000000000000..94894cebf3ab
--- /dev/null
+++ b/pkgs/development/python-modules/tavily-python/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  requests,
+  tiktoken,
+  httpx,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "tavily-python";
+  version = "0.8.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tavily-ai";
+    repo = "tavily-python";
+    rev = "46505f119e6ac0f30d63a4dce0ed9f923705ad97";
+    hash = "sha256-JKrKHFWcJtNCF9Q6vwmsIyX6myrlTxd7Ti7/x2/9Mi0=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    tiktoken
+    httpx
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTests = [
+    # Requires network access to api.tavily.com.
+    "test_invalid_api_key"
+  ];
+
+  pythonImportsCheck = [ "tavily" ];
+
+  meta = {
+    description = "Python wrapper for the Tavily API";
+    homepage = "https://github.com/tavily-ai/tavily-python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sshine ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fcdcc56c2f4c..93535bfbff18 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20613,6 +20613,8 @@ self: super: with self; {
 
   tatsu-lts = callPackage ../development/python-modules/tatsu-lts { };
 
+  tavily-python = callPackage ../development/python-modules/tavily-python { };
+
   taxi = callPackage ../development/python-modules/taxi { };
 
   taxii2-client = callPackage ../development/python-modules/taxii2-client { };
