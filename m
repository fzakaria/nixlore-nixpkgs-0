From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hanna-cloud: init at 0.0.7
Date: Thu, 26 Feb 2026 05:13:48 +0000
Message-ID: <494241.patch.7ddc676131b3@nixpkgs.nixlore.dev>
In-Reply-To: <494241@nixpkgs.nixlore.dev>
References: <494241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494241/commits/7ddc676131b3bc70106f0d4299f9a7af3b72e4a3
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hanna-cloud/default.nix    | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/hanna-cloud/default.nix

diff --git a/pkgs/development/python-modules/hanna-cloud/default.nix b/pkgs/development/python-modules/hanna-cloud/default.nix
new file mode 100644
index 000000000000..7e4102121076
--- /dev/null
+++ b/pkgs/development/python-modules/hanna-cloud/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pycryptodome,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hanna-cloud";
+  version = "0.0.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bestycame";
+    repo = "hanna_cloud";
+    tag = finalAttrs.version;
+    hash = "sha256-UYwM1IbU4LlgBBEbMYX5ovf5/8N1SwyeKTHz6TYZZ24=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pycryptodome
+    requests
+  ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "hanna_cloud" ];
+
+  meta = {
+    description = "Python client for the HannaCloud API";
+    homepage = "https://github.com/bestycame/hanna_cloud";
+    changelog = "https://github.com/bestycame/hanna_cloud/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 018d05fc4efd..28c3085cb4f5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6834,6 +6834,8 @@ self: super: with self; {
 
   hankel = callPackage ../development/python-modules/hankel { };
 
+  hanna-cloud = callPackage ../development/python-modules/hanna-cloud { };
+
   hanzidentifier = callPackage ../development/python-modules/hanzidentifier { };
 
   hap-python = callPackage ../development/python-modules/hap-python { };
