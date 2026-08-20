From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] python3Packages.angr-data: init at 0.2.0
Date: Thu, 20 Aug 2026 23:03:06 +0000
Message-ID: <554851.patch.4016ed59a634@nixpkgs.nixlore.dev>
In-Reply-To: <554851@nixpkgs.nixlore.dev>
References: <554851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554851/commits/4016ed59a634f7edba98b573e342f214e0e576db
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the data dependency required by angr 10.

https://github.com/angr/angr-data

Assisted-by: OpenAI Codex (GPT-6)
---
 .../python-modules/angr-data/default.nix      | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/angr-data/default.nix

diff --git a/pkgs/development/python-modules/angr-data/default.nix b/pkgs/development/python-modules/angr-data/default.nix
new file mode 100644
index 000000000000..0d04ba57e193
--- /dev/null
+++ b/pkgs/development/python-modules/angr-data/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "angr-data";
+  version = "0.2.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "angr";
+    repo = "angr-data";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xnU3XWvYsQGaCFy2GEwkJvsVbZcg7pHqDXUEIftDRNg=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "angr_data" ];
+
+  meta = {
+    description = "Function and type prototype data used by angr";
+    homepage = "https://github.com/angr/angr-data";
+    changelog = "https://github.com/angr/angr-data/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [
+      connornelson
+      fab
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5b6440bbd732..85301e4c26f5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1103,6 +1103,8 @@ self: super: with self; {
 
   angr = callPackage ../development/python-modules/angr { };
 
+  angr-data = callPackage ../development/python-modules/angr-data { };
+
   angrcli = callPackage ../development/python-modules/angrcli { inherit (pkgs) coreutils; };
 
   angrop = callPackage ../development/python-modules/angrop { };
