From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python313Packages.pex-entysec: init at 1.0.0-unstable-2024-10-13
Date: Tue, 13 Jan 2026 18:18:40 +0000
Message-ID: <479770.patch.91279298ab85@nixpkgs.nixlore.dev>
In-Reply-To: <479770@nixpkgs.nixlore.dev>
References: <479770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479770/commits/91279298ab85ae979b2c45e5ac6ecf9ef85032a5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Collection of special tools for providing high quality penetration
testing using pure python programming language

https://github.com/EntySec/Pex
---
 .../python-modules/pex-entysec/default.nix    | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/pex-entysec/default.nix

diff --git a/pkgs/development/python-modules/pex-entysec/default.nix b/pkgs/development/python-modules/pex-entysec/default.nix
new file mode 100644
index 000000000000..be99de21a735
--- /dev/null
+++ b/pkgs/development/python-modules/pex-entysec/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  adb-shell,
+  alive-progress,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatasm,
+  manuf,
+  netaddr,
+  netifaces,
+  paramiko,
+  pefile,
+  pyasyncore,
+  pychromecast,
+  pydantic,
+  pyopenssl,
+  pysnmp,
+  requests,
+  scapy,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pex-entysec";
+  version = "1.0.0-unstable-2024-10-13";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "EntySec";
+    repo = "Pex";
+    # https://github.com/EntySec/Pex/issues/11
+    rev = "0a776da9afc1a88fcb74fac96648666748b3d965";
+    hash = "sha256-37NoQL/BieMoZbaRiIu9QVAO2SEt7QQFPZ+KHzv3dRk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    adb-shell
+    alive-progress
+    hatasm
+    manuf
+    netaddr
+    netifaces
+    paramiko
+    pefile
+    pyasyncore
+    pychromecast
+    pydantic
+    pyopenssl
+    pysnmp
+    requests
+    scapy
+  ];
+
+  pythonImportsCheck = [ "pex" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Collection of special tools for providing high quality penetration testing using pure python programming language";
+    homepage = "https://github.com/EntySec/Pex";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 864d5d5eb910..e50b5f35d263 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12063,6 +12063,8 @@ self: super: with self; {
 
   pex = callPackage ../development/python-modules/pex { };
 
+  pex-entysec = callPackage ../development/python-modules/pex-entysec { };
+
   pexif = callPackage ../development/python-modules/pexif { };
 
   pexpect = callPackage ../development/python-modules/pexpect { };
