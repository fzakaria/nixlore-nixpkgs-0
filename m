From: "BrockoliniMorgan" <brockjamesmorgan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.trame-client: init at version 3.11.4
Date: Thu, 30 Jul 2026 11:52:58 +0000
Message-ID: <547377.patch.9e2b5e09b2a5@nixpkgs.nixlore.dev>
In-Reply-To: <547377@nixpkgs.nixlore.dev>
References: <547377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547377/commits/9e2b5e09b2a5f5b046449f8729537afdd5e8de21
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trame-client/default.nix   | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/trame-client/default.nix

diff --git a/pkgs/development/python-modules/trame-client/default.nix b/pkgs/development/python-modules/trame-client/default.nix
new file mode 100644
index 000000000000..a843047f91a1
--- /dev/null
+++ b/pkgs/development/python-modules/trame-client/default.nix
@@ -0,0 +1,47 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+  wheel,
+  trame-common,
+}:
+
+buildPythonPackage (finalAttrs: {
+  name = "trame-client";
+  version = "3.11.4";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Kitware";
+    repo = "trame-client";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lt0NX206kz8uH7N0Nw5BYoKJojEV5VLyqoT/zPpjibQ=";
+  };
+
+  pyproject = true;
+  build-system = [
+    setuptools
+    wheel
+  ];
+  propagatedBuildInputs = [
+    trame-common
+  ];
+
+  pythonImportsCheck = [
+    "trame_client.encoders"
+    "trame_client.module"
+    "trame_client.resources"
+    "trame_client.ui"
+    "trame_client.utils"
+    "trame_client.widgets"
+  ];
+
+  meta = {
+    description = "Internal client side implementation of trame";
+    homepage = "https://github.com/kitware/trame-client";
+    maintainers = with lib.maintainers; [ BrockoliniMorgan ];
+    license = lib.licenses.mit;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f0484f2d5fff..03d4909ca358 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20583,6 +20583,8 @@ self: super: with self; {
 
   trakit = callPackage ../development/python-modules/trakit { };
 
+  trame-client = callPackage ../development/python-modules/trame-client { };
+
   trame-common = callPackage ../development/python-modules/trame-common { };
 
   trampoline = callPackage ../development/python-modules/trampoline { };
