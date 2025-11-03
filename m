From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.lazy-model: init at 0.4.0
Date: Mon, 03 Nov 2025 12:07:15 +0000
Message-ID: <458085.patch.f82fc1f93653@nixpkgs.nixlore.dev>
In-Reply-To: <458085@nixpkgs.nixlore.dev>
References: <458085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458085/commits/f82fc1f93653bd6430eec54e9fa277653bda7b5f
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lazy-model/default.nix     | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/lazy-model/default.nix

diff --git a/pkgs/development/python-modules/lazy-model/default.nix b/pkgs/development/python-modules/lazy-model/default.nix
new file mode 100644
index 000000000000..49209eb86ed0
--- /dev/null
+++ b/pkgs/development/python-modules/lazy-model/default.nix
@@ -0,0 +1,43 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+
+  # build system
+  poetry-core,
+
+  # dependencies
+  pydantic,
+
+  # test dependencies
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "lazy-model";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "BeanieODM";
+    repo = "lazy_model";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2DeGBSoElCGWJDqvYHLK2Zy+ep2kHV56rDYU2P4mEco=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    pydantic
+  ];
+
+  pythonImportsCheck = [ "lazy_model" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Lazy parsing for Pydantic models";
+    homepage = "https://github.com/BeanieODM/lazy_model";
+    license = lib.licenses.asl20;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ea363ccd24f1..f346785da47d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8378,6 +8378,8 @@ self: super: with self; {
 
   lazy-loader = callPackage ../development/python-modules/lazy-loader { };
 
+  lazy-model = callPackage ../development/python-modules/lazy-model { };
+
   lazy-object-proxy = callPackage ../development/python-modules/lazy-object-proxy { };
 
   lb-matching-tools = callPackage ../development/python-modules/lb-matching-tools { };
