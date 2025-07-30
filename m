From: "sdubey-ks" <sdubey@keepersecurity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.aioice: init at 0.9.0
Date: Wed, 30 Jul 2025 08:43:24 +0000
Message-ID: <429556.patch.0ab4aa45576d@nixpkgs.nixlore.dev>
In-Reply-To: <429556@nixpkgs.nixlore.dev>
References: <429556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429556/commits/0ab4aa45576da94e5339c86fdd017bbb6def8d5a
X-GitHub-Login: sdubey-ks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aioice/default.nix         | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/aioice/default.nix

diff --git a/pkgs/development/python-modules/aioice/default.nix b/pkgs/development/python-modules/aioice/default.nix
new file mode 100644
index 000000000000..325464e59c0e
--- /dev/null
+++ b/pkgs/development/python-modules/aioice/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  attrs,
+  dnspython,
+  netifaces,
+  ifaddr,
+}:
+
+buildPythonPackage rec {
+  pname = "aioice";
+  version = "0.9.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-/CQBscS24ZNy6q6qKP0b2cv2sOQS5IYlKXxTtJXuvR4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    attrs
+    dnspython
+    netifaces
+    ifaddr
+  ];
+
+  pythonImportsCheck = [ "aioice" ];
+
+  meta = {
+    description = "ICE (Interactive Connectivity Establishment) library for asyncio";
+    homepage = "https://github.com/aiortc/aioice";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ sdubey-ks ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b2110427df73..42572c4e517d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -334,6 +334,8 @@ self: super: with self; {
 
   aiohwenergy = callPackage ../development/python-modules/aiohwenergy { };
 
+  aioice = callPackage ../development/python-modules/aioice { };
+
   aioimaplib = callPackage ../development/python-modules/aioimaplib { };
 
   aioimmich = callPackage ../development/python-modules/aioimmich { };
