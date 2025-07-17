From: "sdubey-ks" <sdubey@keepersecurity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.aioice: init at 0.9.0
Date: Thu, 17 Jul 2025 14:07:44 +0000
Message-ID: <426114.patch.0bea8cdcc50e@nixpkgs.nixlore.dev>
In-Reply-To: <426114@nixpkgs.nixlore.dev>
References: <426114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426114/commits/0bea8cdcc50ea71782683e18e258a0ec6949bae4
X-GitHub-Login: sdubey-ks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aioice/default.nix         | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/aioice/default.nix

diff --git a/pkgs/development/python-modules/aioice/default.nix b/pkgs/development/python-modules/aioice/default.nix
new file mode 100644
index 000000000000..3e3739d3951f
--- /dev/null
+++ b/pkgs/development/python-modules/aioice/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, attrs
+, dnspython
+, netifaces
+, ifaddr
+}:
+buildPythonPackage rec {
+  pname = "aioice";
+  version = "0.9.0";
+  pyproject = true;
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-/CQBscS24ZNy6q6qKP0b2cv2sOQS5IYlKXxTtJXuvR4=";
+  };
+  nativeBuildInputs = [ setuptools ];
+  propagatedBuildInputs = [
+    attrs
+    dnspython
+    netifaces
+    ifaddr
+  ];
+  pythonImportsCheck = [ "aioice" ];
+  meta = {
+    description = "An ICE (Interactive Connectivity Establishment) library for asyncio";
+    homepage = "https://github.com/aiortc/aioice";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ sdubey ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7fcb553cdedb..0076da91d734 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -334,6 +334,8 @@ self: super: with self; {
 
   aiohwenergy = callPackage ../development/python-modules/aiohwenergy { };
 
+  aioice = callPackage ../development/python-modules/aioice { };
+
   aioimaplib = callPackage ../development/python-modules/aioimaplib { };
 
   aioimmich = callPackage ../development/python-modules/aioimmich { };
