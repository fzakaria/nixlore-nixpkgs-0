From: "Maximilian Stock" <mxmlnstock@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hoymiles-wifi: init at 0.5.5
Date: Sat, 27 Dec 2025 21:10:41 +0000
Message-ID: <474630.patch.3722b9248112@nixpkgs.nixlore.dev>
In-Reply-To: <474630@nixpkgs.nixlore.dev>
References: <474630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474630/commits/3722b924811275bd134f5495644444e6ff3c0194
X-GitHub-Login: maximumstock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hoymiles-wifi/default.nix  | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/hoymiles-wifi/default.nix

diff --git a/pkgs/development/python-modules/hoymiles-wifi/default.nix b/pkgs/development/python-modules/hoymiles-wifi/default.nix
new file mode 100644
index 000000000000..df0b52ba9ac0
--- /dev/null
+++ b/pkgs/development/python-modules/hoymiles-wifi/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  # build-system
+  setuptools,
+  # dependencies
+  protobuf,
+  crcmod,
+  cryptography,
+}:
+
+buildPythonPackage rec {
+  pname = "hoymiles-wifi";
+  version = "0.5.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "suaveolent";
+    repo = "hoymiles-wifi";
+    tag = "v${version}";
+    hash = "sha256-lI6uEAXhzxQMz2jZ9oDLTnICOc0+ECbWK2MNuK/aUOw=";
+  };
+
+  build-system = [ setuptools ];
+
+  propagatedBuildInputs = [
+    protobuf
+    crcmod
+    cryptography
+  ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [ "hoymiles_wifi" ];
+
+  meta = {
+    changelog = "https://github.com/suaveolent/hoymiles-wifi/releases/tag/${src.tag}";
+    description = "Library to communicate with Hoymiles DTUs and HMS WiFi enabled microinverters via protobuf";
+    homepage = "https://github.com/suaveolent/hoymiles-wifi";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.maximumstock ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 697424104240..c71eeb38ae50 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7160,6 +7160,8 @@ self: super: with self; {
 
   housekeeping = callPackage ../development/python-modules/housekeeping { };
 
+  hoymiles-wifi = callPackage ../development/python-modules/hoymiles-wifi { };
+
   hpack = callPackage ../development/python-modules/hpack { };
 
   hpccm = callPackage ../development/python-modules/hpccm { };
