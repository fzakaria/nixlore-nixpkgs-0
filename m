From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-etherscan-api: init at 2.1.0
Date: Tue, 12 Aug 2025 05:40:25 +0000
Message-ID: <432996.patch.6cb7f918fcd1@nixpkgs.nixlore.dev>
In-Reply-To: <432996@nixpkgs.nixlore.dev>
References: <432996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432996/commits/6cb7f918fcd1104bce96443f1ae04682567ebe4e
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-etherscan-api/default.nix          | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-etherscan-api/default.nix

diff --git a/pkgs/development/python-modules/python-etherscan-api/default.nix b/pkgs/development/python-modules/python-etherscan-api/default.nix
new file mode 100644
index 000000000000..d9df87de0a33
--- /dev/null
+++ b/pkgs/development/python-modules/python-etherscan-api/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "python-etherscan-api";
+  version = "2.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pcko1";
+    repo = "etherscan-python";
+    tag = version;
+    hash = "sha256-HnMhWUKwVQq5RMXwSZo9q20JEnl7YN13ju01L18YAzU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  # Tests require an API key
+  doCheck = false;
+
+  pythonImportsCheck = [ "etherscan" ];
+
+  meta = {
+    description = "A minimal, yet complete, python API for etherscan.io";
+    homepage = "https://github.com/pcko1/etherscan-python";
+    changelog = "https://github.com/pcko1/etherscan-python/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 19828a5367b9..372628b8a0da 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14567,6 +14567,8 @@ self: super: with self; {
 
   python-etcd = callPackage ../development/python-modules/python-etcd { };
 
+  python-etherscan-api = callPackage ../development/python-modules/python-etherscan-api { };
+
   python-ev3dev2 = callPackage ../development/python-modules/python-ev3dev2 { };
 
   python-family-hub-local = callPackage ../development/python-modules/python-family-hub-local { };
