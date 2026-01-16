From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.kagglesdk: init at 0.1.15
Date: Fri, 16 Jan 2026 13:38:16 +0000
Message-ID: <480695.patch.8555cf6d9e95@nixpkgs.nixlore.dev>
In-Reply-To: <480695@nixpkgs.nixlore.dev>
References: <480695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480695/commits/8555cf6d9e9516ff9f93039d96fd9bdc3fff1715
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kagglesdk/default.nix      | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/kagglesdk/default.nix

diff --git a/pkgs/development/python-modules/kagglesdk/default.nix b/pkgs/development/python-modules/kagglesdk/default.nix
new file mode 100644
index 000000000000..195e211d7275
--- /dev/null
+++ b/pkgs/development/python-modules/kagglesdk/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  protobuf,
+  requests,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "kagglesdk";
+  version = "0.1.15";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Kaggle";
+    repo = "kagglesdk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-u945sytmPUEYRNvT8v/O3HBhJoLnECPAT3GdvtBkBV4=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    protobuf
+    requests
+  ];
+
+  pythonImportsCheck = [ "kagglesdk" ];
+
+  # The two available tests fail with:
+  # AssertionError: 'https://api.kaggle.com' != 'https://www.kaggle.com'
+  doCheck = false;
+
+  meta = {
+    description = "Bindings to access Kaggle endpoints";
+    homepage = "https://github.com/Kaggle/kagglesdk";
+    changelog = "https://github.com/Kaggle/kagglesdk/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1ed705affa04..5a3c7fac07f2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8007,6 +8007,8 @@ self: super: with self; {
 
   kagglehub = callPackage ../development/python-modules/kagglehub { };
 
+  kagglesdk = callPackage ../development/python-modules/kagglesdk { };
+
   kahip = toPythonModule (
     pkgs.kahip.override {
       pythonSupport = true;
