From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python313Packages.coincidence: init 0.6.6
Date: Sun, 04 Jan 2026 02:30:00 +0000
Message-ID: <476764.patch.a63c2cd5e617@nixpkgs.nixlore.dev>
In-Reply-To: <476764@nixpkgs.nixlore.dev>
References: <476764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476764/commits/a63c2cd5e6175a50c6e418eb1a646e3d74785480
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Helper functions for pytest

https://github.com/python-coincidence/coincidence
---
 .../python-modules/coincidence/default.nix    | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/coincidence/default.nix

diff --git a/pkgs/development/python-modules/coincidence/default.nix b/pkgs/development/python-modules/coincidence/default.nix
new file mode 100644
index 000000000000..d0649f5ceaf1
--- /dev/null
+++ b/pkgs/development/python-modules/coincidence/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytest-regressions,
+  pytest-timeout,
+  pytestCheckHook,
+  toml,
+  typing-extensions,
+  whey,
+}:
+
+buildPythonPackage rec {
+  pname = "coincidence";
+  version = "0.6.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "python-coincidence";
+    repo = "coincidence";
+    tag = "v${version}";
+    hash = "sha256-ktSuUzAwMych6Y2eJWMUfG1a3mGypg8L20f/105RFXc=";
+  };
+
+  build-system = [ whey ];
+
+  dependencies = [ typing-extensions ];
+
+  nativeCheckInputs = [
+    pytest-regressions
+    pytest-timeout
+    pytestCheckHook
+    toml
+  ];
+
+  pythonImportsCheck = [ "coincidence" ];
+
+  meta = {
+    description = "Helper functions for pytest";
+    homepage = "https://github.com/python-coincidence/coincidence";
+    changelog = "https://github.com/python-coincidence/coincidence/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b9f0fc43bfae..21bc493f9498 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2892,6 +2892,8 @@ self: super: with self; {
 
   coinbase-advanced-py = callPackage ../development/python-modules/coinbase-advanced-py { };
 
+  coincidence = callPackage ../development/python-modules/coincidence { };
+
   coincurve = callPackage ../development/python-modules/coincurve { inherit (pkgs) secp256k1; };
 
   coinmetrics-api-client = callPackage ../development/python-modules/coinmetrics-api-client { };
