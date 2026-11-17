From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.grandstream-home-api: init at 0.1.7
Date: Tue, 17 Nov 2026 04:53:16 +0000
Message-ID: <589325.patch.4e24efe24925@nixpkgs.nixlore.dev>
In-Reply-To: <589325@nixpkgs.nixlore.dev>
References: <589325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589325/commits/4e24efe2492556162ef4e65076d2b0899f6e5545
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grandstream-home-api/default.nix          | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/grandstream-home-api/default.nix

diff --git a/pkgs/development/python-modules/grandstream-home-api/default.nix b/pkgs/development/python-modules/grandstream-home-api/default.nix
new file mode 100644
index 000000000000..0d73b5348f1d
--- /dev/null
+++ b/pkgs/development/python-modules/grandstream-home-api/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  cryptography,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+  requests,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "grandstream-home-api";
+  version = "0.1.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "wtxu-gs";
+    repo = "grandstream_home_api";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NBxd+TQkpWQ9g4EQJPleO32ve9IVUnWJUANvZtt4p04=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    cryptography
+    requests
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "grandstream_home_api" ];
+
+  meta = {
+    description = "Python API library for Grandstream GDS/GSC, GNS and GWN Switch devices";
+    homepage = "https://github.com/wtxu-gs/grandstream_home_api";
+    changelog = "https://github.com/wtxu-gs/grandstream_home_api/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 412dfadddcca..5caf0266ef98 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7366,6 +7366,8 @@ self: super: with self; {
 
   grandalf = callPackage ../development/python-modules/grandalf { };
 
+  grandstream-home-api = callPackage ../development/python-modules/grandstream-home-api { };
+
   granian = callPackage ../development/python-modules/granian { };
 
   graph-tool = callPackage ../development/python-modules/graph-tool { inherit (pkgs) cgal; };
