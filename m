From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.pycryptotools: init at 0.3.1
Date: Wed, 15 Apr 2026 13:17:59 +0000
Message-ID: <510300.patch.ebf31a316d8c@nixpkgs.nixlore.dev>
In-Reply-To: <510300@nixpkgs.nixlore.dev>
References: <510300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510300/commits/ebf31a316d8ca70981840227f294df873c4ad3c1
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycryptotools/default.nix  | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycryptotools/default.nix

diff --git a/pkgs/development/python-modules/pycryptotools/default.nix b/pkgs/development/python-modules/pycryptotools/default.nix
new file mode 100644
index 000000000000..9d95dc60895b
--- /dev/null
+++ b/pkgs/development/python-modules/pycryptotools/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  base58,
+  cashaddress,
+  pbkdf2,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "pycryptotools";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-oXvBit2Z8o6QXC12ob1jX9A0wsev6Kfbtwz/fBmnRls=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    base58
+    cashaddress
+    pbkdf2
+    requests
+  ];
+
+  pythonImportsCheck = [ "pycryptotools" ];
+
+  meta = {
+    description = "Python crypto coin tools";
+    homepage = "https://github.com/Toporin/pycryptotools";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ stargate01 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6cc71fc903cb..83d99f570abe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13530,6 +13530,8 @@ self: super: with self; {
 
   pycryptodomex = callPackage ../development/python-modules/pycryptodomex { };
 
+  pycryptotools = callPackage ../development/python-modules/pycryptotools { };
+
   pycsdr = callPackage ../development/python-modules/pycsdr { };
 
   pycsspeechtts = callPackage ../development/python-modules/pycsspeechtts { };
