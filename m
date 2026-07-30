From: "BrockoliniMorgan" <brockjamesmorgan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.trame-server: init at version 3.10.0
Date: Thu, 30 Jul 2026 11:52:59 +0000
Message-ID: <547377.patch.c049e5b085da@nixpkgs.nixlore.dev>
In-Reply-To: <547377@nixpkgs.nixlore.dev>
References: <547377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547377/commits/c049e5b085da634b93d4f61ef421b0fc768712ee
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trame-server/default.nix   | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/trame-server/default.nix

diff --git a/pkgs/development/python-modules/trame-server/default.nix b/pkgs/development/python-modules/trame-server/default.nix
new file mode 100644
index 000000000000..89136d140a45
--- /dev/null
+++ b/pkgs/development/python-modules/trame-server/default.nix
@@ -0,0 +1,49 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+  wslink,
+  more-itertools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  name = "trame-server";
+  version = "3.10.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Kitware";
+    repo = "trame-server";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-M3UQYJlo539y3M0LyxkHeQJgpVt+AkSXyjpVpukdV8w=";
+  };
+
+  pyproject = true;
+  build-system = [
+    setuptools
+  ];
+  propagatedBuildInputs = [
+    wslink
+    more-itertools
+  ];
+
+  pythonImportsCheck = [
+    "trame_server.utils"
+    "trame_server.client"
+    "trame_server.controller"
+    "trame_server.core"
+    "trame_server.http"
+    "trame_server.protocol"
+    "trame_server.state"
+    "trame_server.ui"
+  ];
+
+  meta = {
+    description = "Internal server side implementation of trame";
+    homepage = "https://github.com/kitware/trame-server";
+    maintainers = with lib.maintainers; [ BrockoliniMorgan ];
+    license = lib.licenses.asl20;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 03d4909ca358..68d1d454f8ae 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20587,6 +20587,8 @@ self: super: with self; {
 
   trame-common = callPackage ../development/python-modules/trame-common { };
 
+  trame-server = callPackage ../development/python-modules/trame-server { };
+
   trampoline = callPackage ../development/python-modules/trampoline { };
 
   transaction = callPackage ../development/python-modules/transaction { };
