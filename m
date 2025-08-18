From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Pacakges.clx-sdk-xms: init at 0-unstable-2017-01-23
Date: Mon, 18 Aug 2025 01:53:14 +0000
Message-ID: <434604.patch.709056bd4543@nixpkgs.nixlore.dev>
In-Reply-To: <434604@nixpkgs.nixlore.dev>
References: <434604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434604/commits/709056bd4543aa001bc068ee67c8c2a513baa3ec
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clx-sdk-xms/default.nix    | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/clx-sdk-xms/default.nix

diff --git a/pkgs/development/python-modules/clx-sdk-xms/default.nix b/pkgs/development/python-modules/clx-sdk-xms/default.nix
new file mode 100644
index 000000000000..dd5a56dfbca0
--- /dev/null
+++ b/pkgs/development/python-modules/clx-sdk-xms/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  iso8601,
+  requests,
+  setuptools,
+  unstableGitUpdater,
+}:
+
+buildPythonPackage {
+  pname = "clx-sdk-xms";
+  version = "0-unstable-2017-01-23";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "clxcommunications";
+    repo = "sdk-xms-python";
+    rev = "8d629cd7bcaf91eaafee265a825e3c52191f1425";
+    hash = "sha256-qMR9OT+QAKZGwDuoZVAtfKD3PQB7rEU/iTRjgACVGBs=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    iso8601
+    requests
+  ];
+
+  pythonImportsCheck = [ "clx.xms" ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Python SDK for the CLX Communications REST API (XMS) for sending and receiving SMS";
+    homepage = "https://github.com/clxcommunications/sdk-xms-python";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 897ed22dd676..609944c013d2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2692,6 +2692,8 @@ self: super: with self; {
 
   clustershell = callPackage ../development/python-modules/clustershell { };
 
+  clx-sdk-xms = callPackage ../development/python-modules/clx-sdk-xms { };
+
   cma = callPackage ../development/python-modules/cma { };
 
   cmaes = callPackage ../development/python-modules/cmaes { };
