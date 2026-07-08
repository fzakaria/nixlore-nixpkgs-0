From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.arwn-client: init at 0.2.1
Date: Wed, 08 Jul 2026 23:14:21 +0000
Message-ID: <539746.patch.49586ee0f7f7@nixpkgs.nixlore.dev>
In-Reply-To: <539746@nixpkgs.nixlore.dev>
References: <539746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539746/commits/49586ee0f7f73f6e2000e3a42d72917c9d785717
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/arwn-client/default.nix    | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/arwn-client/default.nix

diff --git a/pkgs/development/python-modules/arwn-client/default.nix b/pkgs/development/python-modules/arwn-client/default.nix
new file mode 100644
index 000000000000..b406704a86bf
--- /dev/null
+++ b/pkgs/development/python-modules/arwn-client/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  click,
+  paho-mqtt,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "arwn-client";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sdague";
+    repo = "arwn-client";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-By4dZlzR3It4UkYss+RPsKt9Easkegv6VbLd0SSaC2U=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    click
+    paho-mqtt
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "arwn_client" ];
+
+  meta = {
+    description = "Python client library for parsing ARWN weather station MQTT messages";
+    homepage = "https://github.com/sdague/arwn-client";
+    changelog = "https://github.com/sdague/arwn-client/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    mainProgram = "arwn-client";
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5108c480dd04..7fb9b06a10e4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1347,6 +1347,8 @@ self: super: with self; {
 
   arviz-stats = callPackage ../development/python-modules/arviz-stats { };
 
+  arwn-client = callPackage ../development/python-modules/arwn-client { };
+
   arxiv = callPackage ../development/python-modules/arxiv { };
 
   arxiv2bib = callPackage ../development/python-modules/arxiv2bib { };
