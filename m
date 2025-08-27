From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.uplink-protobuf: init at 0.1.0
Date: Wed, 27 Aug 2025 04:05:17 +0000
Message-ID: <437379.patch.038508f192f6@nixpkgs.nixlore.dev>
In-Reply-To: <437379@nixpkgs.nixlore.dev>
References: <437379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437379/commits/038508f192f6024162a6f99f4ab5314980ece81b
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../uplink-protobuf/default.nix               | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/uplink-protobuf/default.nix

diff --git a/pkgs/development/python-modules/uplink-protobuf/default.nix b/pkgs/development/python-modules/uplink-protobuf/default.nix
new file mode 100644
index 000000000000..1bf054a94386
--- /dev/null
+++ b/pkgs/development/python-modules/uplink-protobuf/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  uplink,
+  protobuf,
+  pytestCheckHook,
+  pytest-mock,
+}:
+
+buildPythonPackage rec {
+  pname = "uplink-protobuf";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "prkumar";
+    repo = "uplink-protobuf";
+    tag = "v${version}";
+    hash = "sha256-HeA5bGmYSysidhz8YbST0uTqZ9BKFYQENrWuhcUZ7qY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    uplink
+    protobuf
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-mock
+  ];
+
+  pythonImportsCheck = [ "uplink_protobuf" ];
+
+  meta = {
+    description = "Protocol Buffers (Protobuf) support for Uplink";
+    homepage = "https://github.com/prkumar/uplink-protobuf";
+    changelog = "https://github.com/prkumar/uplink-protobuf/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f51349c78d3d..1084a8a5868c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19333,6 +19333,8 @@ self: super: with self; {
 
   uplink = callPackage ../development/python-modules/uplink { };
 
+  uplink-protobuf = callPackage ../development/python-modules/uplink-protobuf { };
+
   upnpy = callPackage ../development/python-modules/upnpy { };
 
   uproot = callPackage ../development/python-modules/uproot { };
