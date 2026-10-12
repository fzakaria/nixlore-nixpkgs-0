From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.angr-data: init at 0.2.0
Date: Mon, 12 Oct 2026 09:56:31 +0000
Message-ID: <573135.patch.2251219d8c9d@nixpkgs.nixlore.dev>
In-Reply-To: <573135@nixpkgs.nixlore.dev>
References: <573135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573135/commits/2251219d8c9ded5d0abe7c0b5a7d25302a60a80d
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/angr-data/default.nix      | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/angr-data/default.nix

diff --git a/pkgs/development/python-modules/angr-data/default.nix b/pkgs/development/python-modules/angr-data/default.nix
new file mode 100644
index 000000000000..f4e8a35c16ce
--- /dev/null
+++ b/pkgs/development/python-modules/angr-data/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "angr-data";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "angr";
+    repo = "angr-data";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xnU3XWvYsQGaCFy2GEwkJvsVbZcg7pHqDXUEIftDRNg=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  meta = {
+    description = "Function and type prototype definitions for angr";
+    homepage = "https://github.com/angr/angr-data";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ letgamer ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b739ab471030..eea4b450580b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1101,6 +1101,8 @@ self: super: with self; {
 
   angr = callPackage ../development/python-modules/angr { };
 
+  angr-data = callPackage ../development/python-modules/angr-data { };
+
   angrcli = callPackage ../development/python-modules/angrcli { inherit (pkgs) coreutils; };
 
   angrop = callPackage ../development/python-modules/angrop { };
