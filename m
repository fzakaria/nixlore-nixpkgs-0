From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python3Packages.reinkpy: init at 2.240918.1-unstable-2026-10-20
Date: Thu, 05 Feb 2026 16:51:40 +0000
Message-ID: <487343.patch.ba498909258c@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/ba498909258c1193e6a18f6f814a78c3dc7ab8ae
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/reinkpy/default.nix        | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/reinkpy/default.nix

diff --git a/pkgs/development/python-modules/reinkpy/default.nix b/pkgs/development/python-modules/reinkpy/default.nix
new file mode 100644
index 000000000000..f3c6437dbbac
--- /dev/null
+++ b/pkgs/development/python-modules/reinkpy/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitea,
+  setuptools,
+  setuptools-scm,
+  pyusb,
+  asciimatics,
+  pysnmp,
+  zeroconf,
+}:
+
+buildPythonPackage {
+  pname = "reinkpy";
+  version = "2.261020.0"; # The proper version would be 2.240918.1-unstable-2026-10-20 but then the package no longer compiles
+  pyproject = true;
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "atufi";
+    repo = "reinkpy";
+    rev = "56af2c8277059f3ddccd9e4b9b51cfac65569531";
+    hash = "sha256-XCdU+Q+bMn3IMwceZcxufgbXUqEHRSaBvn8g6yaQ8uc=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    # USB
+    pyusb
+
+    # UI
+    asciimatics
+
+    # Network (not working, see longDescription below)
+    pysnmp
+    zeroconf
+  ];
+
+  pythonImportsCheck = [ "reinkpy" ];
+
+  meta = with lib; {
+    description = "Waste ink counter resetter for some (EPSON) printers";
+    longDescription = ''
+      Note that the networking portion of this package does not work currently, as Nixpkgs has incompatible versions of some libraries.
+      See https://codeberg.org/atufi/reinkpy/issues/29 and https://codeberg.org/atufi/reinkpy/issues/27 for two issues that are caused by this.
+      This should work again once https://codeberg.org/atufi/reinkpy/issues/28 has been closed (and the package has been updated).
+    '';
+    homepage = "https://codeberg.org/atufi/reinkpy";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ Luflosi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c759c0f95b1..55fbbf950ce1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18397,6 +18397,8 @@ self: super: with self; {
 
   reikna = callPackage ../development/python-modules/reikna { };
 
+  reinkpy = callPackage ../development/python-modules/reinkpy { };
+
   related = callPackage ../development/python-modules/related { };
 
   relatorio = callPackage ../development/python-modules/relatorio { };
