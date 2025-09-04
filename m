From: "Gurjaka" <esartia.gurika@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python313Packages.warc3-wet: init at unstable-2024-07-17
Date: Thu, 04 Sep 2025 11:11:31 +0000
Message-ID: <440120.patch.5925c1f79982@nixpkgs.nixlore.dev>
In-Reply-To: <440120@nixpkgs.nixlore.dev>
References: <440120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440120/commits/5925c1f79982f60ce51ca79469b387f1e040a2e0
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/warc3-wet/default.nix      | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/warc3-wet/default.nix

diff --git a/pkgs/development/python-modules/warc3-wet/default.nix b/pkgs/development/python-modules/warc3-wet/default.nix
new file mode 100644
index 000000000000..f26e7f844204
--- /dev/null
+++ b/pkgs/development/python-modules/warc3-wet/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  setuptools,
+  fetchFromGitHub,
+  pytestCheckHook,
+}:
+buildPythonPackage {
+  pname = "warc3-wet";
+  version = "0.2.5-unstable-2024-07-17";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Willian-Zhang";
+    repo = "warc3";
+    rev = "a882c486c2bd1a0768713cdb89bdb879d8b966d5"; # no tags
+    hash = "sha256-YR8JOrWPKagvMl8YOeG/OgozzyMQm8BfvwwYI9Xh5EI=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "warc"
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Python 3 library for reading and writing warc files";
+    homepage = "https://github.com/Willian-Zhang/warc3";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ gurjaka ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fb5306841349..0b63f60a4791 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19782,6 +19782,8 @@ self: super: with self; {
 
   warble = callPackage ../development/python-modules/warble { };
 
+  warc3-wet = callPackage ../development/python-modules/warc3-wet { };
+
   warcio = callPackage ../development/python-modules/warcio { };
 
   ward = callPackage ../development/python-modules/ward { };
