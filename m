From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tikteck: init at 0.4
Date: Mon, 18 Aug 2025 02:18:24 +0000
Message-ID: <434613.patch.da3913b61b59@nixpkgs.nixlore.dev>
In-Reply-To: <434613@nixpkgs.nixlore.dev>
References: <434613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434613/commits/da3913b61b59c4440e9e34beb983eb49d4abf397
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/tikteck/default.nix        | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/tikteck/default.nix

diff --git a/pkgs/development/python-modules/tikteck/default.nix b/pkgs/development/python-modules/tikteck/default.nix
new file mode 100644
index 000000000000..fdc1aeadd4fe
--- /dev/null
+++ b/pkgs/development/python-modules/tikteck/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  bluepy,
+  pycryptodome,
+}:
+
+buildPythonPackage rec {
+  pname = "tikteck";
+  version = "0.4";
+  pyproject = true;
+
+  # github doesn't have any tags unfortunately
+  src = fetchPypi {
+    pname = "tikteck";
+    inherit version;
+    hash = "sha256-KEbGT2RXLFMQ49gltOYcbE+ebJ1kiXzhT0DIeVXsSJM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    bluepy
+    pycryptodome
+  ];
+
+  pythonImportsCheck = [ "tikteck" ];
+
+  # no upstream tests exist
+  doCheck = false;
+
+  meta = {
+    description = "Control Tikteck Bluetooth LED bulbs";
+    homepage = "https://github.com/mjg59/python-tikteck";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 897ed22dd676..632eea37ec37 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18126,6 +18126,8 @@ self: super: with self; {
 
   tika-client = callPackage ../development/python-modules/tika-client { };
 
+  tikteck = callPackage ../development/python-modules/tikteck { };
+
   tiktoken = callPackage ../development/python-modules/tiktoken { };
 
   tikzplotlib = callPackage ../development/python-modules/tikzplotlib { };
