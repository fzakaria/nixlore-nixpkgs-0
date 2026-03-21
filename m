From: "Caleb Norton" <n0603919@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.uploadserver: init at 6.0.1
Date: Sat, 21 Mar 2026 21:03:44 +0000
Message-ID: <502032.patch.9c87c36a4995@nixpkgs.nixlore.dev>
In-Reply-To: <502032@nixpkgs.nixlore.dev>
References: <502032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502032/commits/9c87c36a4995ad4b77f18b47063d2d9f8d4b1877
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/uploadserver/default.nix   | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/uploadserver/default.nix

diff --git a/pkgs/development/python-modules/uploadserver/default.nix b/pkgs/development/python-modules/uploadserver/default.nix
new file mode 100644
index 000000000000..6b769cfc9cc8
--- /dev/null
+++ b/pkgs/development/python-modules/uploadserver/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  urllib3,
+  requests,
+  curl,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "uploadserver";
+  version = "6.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Densaugeo";
+    repo = "uploadserver";
+    tag = finalAttrs.version;
+    hash = "sha256-3obQZF9dY9rRVpeU4362o3ZC95hQtXFhxSNryxPAoLM=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    urllib3
+    requests
+    curl
+  ];
+
+  env.VERBOSE = 0;
+  env.PROTOCOL = "HTTP";
+  enabledTestPaths = [ "test.py" ];
+
+  pythonImportsCheck = [ "uploadserver" ];
+
+  meta = {
+    description = "Python's http.server extended to include a file upload page";
+    homepage = "https://github.com/Densaugeo/uploadserver";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.gigamonster256 ];
+    mainProgram = "uploadserver";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 91e3fa92ccda..4959cbb41b43 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20515,6 +20515,8 @@ self: super: with self; {
 
   uplink-protobuf = callPackage ../development/python-modules/uplink-protobuf { };
 
+  uploadserver = callPackage ../development/python-modules/uploadserver { };
+
   upnpy = callPackage ../development/python-modules/upnpy { };
 
   uproot = callPackage ../development/python-modules/uproot { };
