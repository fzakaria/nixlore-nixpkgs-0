From: "Gurjaka" <esartia.gurika@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python313Packages.warc3-wet-clueweb: init at unstable-2020-12-07
Date: Thu, 04 Sep 2025 11:11:32 +0000
Message-ID: <440120.patch.8efe6dc4f8c7@nixpkgs.nixlore.dev>
In-Reply-To: <440120@nixpkgs.nixlore.dev>
References: <440120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440120/commits/8efe6dc4f8c72b4cb5aea6564c4ec85f0bcb3d8a
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../warc3-wet-clueweb/default.nix             | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/warc3-wet-clueweb/default.nix

diff --git a/pkgs/development/python-modules/warc3-wet-clueweb/default.nix b/pkgs/development/python-modules/warc3-wet-clueweb/default.nix
new file mode 100644
index 000000000000..9c20a9ce51de
--- /dev/null
+++ b/pkgs/development/python-modules/warc3-wet-clueweb/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  setuptools,
+  fetchFromGitHub,
+  pytestCheckHook,
+}:
+buildPythonPackage {
+  pname = "warc3-wet-clueweb";
+  version = "2.5-unstable-2020-12-07";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gurjaka";
+    repo = "warc3-clueweb";
+    rev = "c9ccfe1b312924abee118528782fe11ea7a0701c";
+    hash = "sha256-UH9CUPb3vNWC+wJSA1+aCnG113y0yu/ZISHMgllk0Es=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "warc3_wet_clueweb09"
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Python 3 library for reading and writing warc files";
+    homepage = "https://github.com/seanmacavaney/warc3-clueweb";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ gurjaka ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b63f60a4791..fa0c69ff5599 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19784,6 +19784,8 @@ self: super: with self; {
 
   warc3-wet = callPackage ../development/python-modules/warc3-wet { };
 
+  warc3-wet-clueweb = callPackage ../development/python-modules/warc3-wet-clueweb { };
+
   warcio = callPackage ../development/python-modules/warcio { };
 
   ward = callPackage ../development/python-modules/ward { };
