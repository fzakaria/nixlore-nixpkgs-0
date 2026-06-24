From: "starmaid" <nicholas.masso.14@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ipinfo: init at 5.3.0
Date: Wed, 24 Jun 2026 08:38:03 +0000
Message-ID: <534855.patch.f77cf7b50dcf@nixpkgs.nixlore.dev>
In-Reply-To: <534855@nixpkgs.nixlore.dev>
References: <534855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534855/commits/f77cf7b50dcfdd75313124d373a87c4cc95f2cd7
X-GitHub-Login: starmaid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ipinfo/default.nix         | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/ipinfo/default.nix

diff --git a/pkgs/development/python-modules/ipinfo/default.nix b/pkgs/development/python-modules/ipinfo/default.nix
new file mode 100644
index 000000000000..6cdca637344e
--- /dev/null
+++ b/pkgs/development/python-modules/ipinfo/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  aiohttp,
+  cachetools,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "ipinfo";
+  version = "5.3.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-eVP2ak/Sio8oCLNTQC5ZXYMQpFUAj5VOGoeMzntOcTM=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "ipinfo" ];
+
+  dependencies = [
+    aiohttp
+    cachetools
+    requests
+  ];
+
+  meta = {
+    homepage = "https://github.com/ipinfo/python";
+    description = "Official Python Library for IPinfo API";
+    license = lib.licenses.apsl20;
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c27fa1eb61d7..fa61df9c417b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7811,6 +7811,8 @@ self: super: with self; {
 
   ipfshttpclient = callPackage ../development/python-modules/ipfshttpclient { };
 
+  ipinfo = callPackage ../development/python-modules/ipinfo { };
+
   iplotx = callPackage ../development/python-modules/iplotx { };
 
   ipsw-parser = callPackage ../development/python-modules/ipsw-parser { };
