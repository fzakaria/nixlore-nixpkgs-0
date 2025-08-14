From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyworxcloud: init at 4.1.43
Date: Thu, 14 Aug 2025 14:34:01 +0000
Message-ID: <433697.patch.66eed59381f8@nixpkgs.nixlore.dev>
In-Reply-To: <433697@nixpkgs.nixlore.dev>
References: <433697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433697/commits/66eed59381f8999f2fa2fca5bf44bbc52394faca
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module for integrating with Worx Cloud devices

https://github.com/MTrab/pyworxcloud
---
 .../python-modules/pyworxcloud/default.nix    | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyworxcloud/default.nix

diff --git a/pkgs/development/python-modules/pyworxcloud/default.nix b/pkgs/development/python-modules/pyworxcloud/default.nix
new file mode 100644
index 000000000000..e57008504932
--- /dev/null
+++ b/pkgs/development/python-modules/pyworxcloud/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  paho-mqtt,
+  requests,
+  urllib3,
+}:
+
+buildPythonPackage rec {
+  pname = "pyworxcloud";
+  version = "4.1.43";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MTrab";
+    repo = "pyworxcloud";
+    tag = "v${version}";
+    hash = "sha256-DMkyek9Y3vQnzcds5MUALVH3o1dW6X6eIkurFC8rLO4=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    paho-mqtt
+    requests
+    urllib3
+  ];
+
+  pythonImportsCheck = [ "pyworxcloud" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Module for integrating with Worx Cloud devices";
+    homepage = "https://github.com/MTrab/pyworxcloud";
+    changelog = "https://github.com/MTrab/pyworxcloud/releases/tag/${src.tag}";
+    license = with lib.licenses; [
+      gpl3Only
+      mit
+    ];
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 075037751fe6..8303eb59c5d1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15205,6 +15205,8 @@ self: super: with self; {
 
   pyworld = callPackage ../development/python-modules/pyworld { };
 
+  pyworxcloud = callPackage ../development/python-modules/pyworxcloud { };
+
   pyws66i = callPackage ../development/python-modules/pyws66i { };
 
   pyx = callPackage ../development/python-modules/pyx { };
