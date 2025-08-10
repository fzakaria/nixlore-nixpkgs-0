From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pypasser: init at 0.0.5
Date: Sun, 10 Aug 2025 02:58:05 +0000
Message-ID: <432420.patch.7d055ef5ca08@nixpkgs.nixlore.dev>
In-Reply-To: <432420@nixpkgs.nixlore.dev>
References: <432420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432420/commits/7d055ef5ca085a20c22e0714e95b70761740d409
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pypasser/default.nix       | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/pypasser/default.nix

diff --git a/pkgs/development/python-modules/pypasser/default.nix b/pkgs/development/python-modules/pypasser/default.nix
new file mode 100644
index 000000000000..47c1fbe39294
--- /dev/null
+++ b/pkgs/development/python-modules/pypasser/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pythonRelaxDepsHook,
+  pydub,
+  pysocks,
+  requests,
+  selenium,
+  speechrecognition,
+}:
+
+buildPythonPackage rec {
+  pname = "pypasser";
+  version = "0.0.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "xHossein";
+    repo = "PyPasser";
+    tag = version;
+    hash = "sha256-vqa+Xap9dYvjJMiGNGNmegh7rmAqwf3//MH47xwr/T0=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    "speechrecognition"
+  ];
+
+  dependencies = [
+    pydub
+    pysocks
+    requests
+    selenium
+    speechrecognition
+  ];
+
+  pythonImportsCheck = [
+    "pypasser"
+    "pypasser.reCaptchaV2"
+    "pypasser.reCaptchaV3"
+  ];
+
+  # Package has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Bypassing reCaptcha V3 by sending HTTP requests & solving reCaptcha V2 using speech to text";
+    homepage = "https://github.com/xHossein/PyPasser";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 009c0093e8fa..6ea109f352cd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13517,6 +13517,8 @@ self: super: with self; {
 
   pypass = callPackage ../development/python-modules/pypass { };
 
+  pypasser = callPackage ../development/python-modules/pypasser { };
+
   pypblib = callPackage ../development/python-modules/pypblib { };
 
   pypca = callPackage ../development/python-modules/pypca { };
