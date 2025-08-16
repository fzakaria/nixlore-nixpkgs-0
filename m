From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pilight: init at 0.1.1
Date: Sat, 16 Aug 2025 06:00:36 +0000
Message-ID: <434151.patch.96800982d9f2@nixpkgs.nixlore.dev>
In-Reply-To: <434151@nixpkgs.nixlore.dev>
References: <434151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434151/commits/96800982d9f27f72e6aa8600658108fbd1a773c4
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pilight/default.nix        | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/pilight/default.nix

diff --git a/pkgs/development/python-modules/pilight/default.nix b/pkgs/development/python-modules/pilight/default.nix
new file mode 100644
index 000000000000..ab150e657a10
--- /dev/null
+++ b/pkgs/development/python-modules/pilight/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pilight";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DavidLP";
+    repo = "pilight";
+    tag = version;
+    hash = "sha256-8KLEeyf1uwYjsBfIoi+736cu+We6OjLvptCXL539bDA=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  postPatch = ''
+    substituteInPlace pilight/test/test_client.py \
+      --replace-fail "from mock import patch, call" "from unittest.mock import patch, call" \
+      --replace-fail "pilight_client.isAlive()" "pilight_client.is_alive()"
+  '';
+
+  pythonImportsCheck = [ "pilight" ];
+
+  meta = {
+    description = "Pure python module to connect to a pilight daemon to send and receive commands";
+    homepage = "https://github.com/DavidLP/pilight";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 74ca9d727350..3cc8a89ddf4a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11628,6 +11628,8 @@ self: super: with self; {
 
   pikepdf = callPackage ../development/python-modules/pikepdf { };
 
+  pilight = callPackage ../development/python-modules/pilight { };
+
   pilkit = callPackage ../development/python-modules/pilkit { };
 
   pillow = callPackage ../development/python-modules/pillow {
