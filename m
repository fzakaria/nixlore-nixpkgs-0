From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.koji: init at 1.36.0
Date: Tue, 07 Jul 2026 07:59:24 +0000
Message-ID: <539188.patch.5e4b4a5205d5@nixpkgs.nixlore.dev>
In-Reply-To: <539188@nixpkgs.nixlore.dev>
References: <539188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539188/commits/5e4b4a5205d5bf42d4acc752689fd347b658de47
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/koji/default.nix           | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/koji/default.nix

diff --git a/pkgs/development/python-modules/koji/default.nix b/pkgs/development/python-modules/koji/default.nix
new file mode 100644
index 000000000000..e86b4b5384f0
--- /dev/null
+++ b/pkgs/development/python-modules/koji/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  defusedxml,
+  python-dateutil,
+  requests,
+  requests-gssapi,
+  six,
+}:
+
+buildPythonPackage rec {
+  pname = "koji";
+  version = "1.36.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-SBVSueyarVXjk8bF+S6DS8Iojh2gHqZ+5IymNGbEBJ4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    defusedxml
+    python-dateutil
+    requests
+    requests-gssapi
+    six
+  ];
+
+  pythonImportsCheck = [
+    "koji"
+    "koji_cli"
+  ];
+
+  meta = {
+    description = "System for building and tracking RPMs";
+    homepage = "https://pagure.io/koji/";
+    license = with lib.licenses; [
+      lgpl2Plus
+      gpl2Plus
+    ];
+    maintainers = with lib.maintainers; [ katexochen ];
+    mainProgram = "koji";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dccbfc02f446..7ac3053e184a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9329,6 +9329,8 @@ self: super: with self; {
 
   knx-telegram-store = callPackage ../development/python-modules/knx-telegram-store { };
 
+  koji = callPackage ../development/python-modules/koji { };
+
   kokoro = callPackage ../development/python-modules/kokoro { };
 
   kombu = callPackage ../development/python-modules/kombu { };
