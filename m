From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.timg: init at 1.6.1
Date: Sat, 06 Sep 2025 00:42:38 +0000
Message-ID: <440551.patch.1fe43afee2cb@nixpkgs.nixlore.dev>
In-Reply-To: <440551@nixpkgs.nixlore.dev>
References: <440551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440551/commits/1fe43afee2cb3f0ab767b10b72eb25d5597aa00e
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: renesat <self@renesat.me>
---
 .../python-modules/timg/default.nix           | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/timg/default.nix

diff --git a/pkgs/development/python-modules/timg/default.nix b/pkgs/development/python-modules/timg/default.nix
new file mode 100644
index 000000000000..7e8a3c208846
--- /dev/null
+++ b/pkgs/development/python-modules/timg/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pillow,
+}:
+
+buildPythonPackage rec {
+  pname = "timg";
+  version = "1.1.6";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-k42TmsNQIwD3ueParfXaD4jFuG/eWILXO0Op0Ci9S/0=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pillow
+  ];
+
+  pythonImportsCheck = [
+    "timg"
+  ];
+
+  meta = {
+    description = "Display an image in terminal";
+    homepage = "https://github.com/adzierzanowski/timg";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      euxane
+      renesat
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b309d67c0776..c5c0893d2ca6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18260,6 +18260,8 @@ self: super: with self; {
 
   timezonefinder = callPackage ../development/python-modules/timezonefinder { };
 
+  timg = callPackage ../development/python-modules/timg { };
+
   timing-asgi = callPackage ../development/python-modules/timing-asgi { };
 
   timm = callPackage ../development/python-modules/timm { };
