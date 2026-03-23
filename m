From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Package.cx-logging: init at 3.2.1
Date: Mon, 23 Mar 2026 02:20:06 +0000
Message-ID: <502380.patch.2b5995c9c0af@nixpkgs.nixlore.dev>
In-Reply-To: <502380@nixpkgs.nixlore.dev>
References: <502380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502380/commits/2b5995c9c0af4a28edc8746f7292a082149335d8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cx-logging/default.nix     | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/cx-logging/default.nix

diff --git a/pkgs/development/python-modules/cx-logging/default.nix b/pkgs/development/python-modules/cx-logging/default.nix
new file mode 100644
index 000000000000..17a358200068
--- /dev/null
+++ b/pkgs/development/python-modules/cx-logging/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  filelock,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "cx-logging";
+  version = "3.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "anthony-tuininga";
+    repo = "cx_Logging";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aBLIzjkB0X8jboEQ3CNHLBPX5Mx1IJjmPKvJRqcfozI=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools>=70.1,<75" "setuptools"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ filelock ];
+
+  pythonImportsCheck = [ "cx_Logging" ];
+
+  meta = {
+    description = "Python and C interfaces for logging";
+    changelog = "https://github.com/anthony-tuininga/cx_Logging/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7f2950f18423..39aca9b707fb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3452,6 +3452,8 @@ self: super: with self; {
 
   cx-freeze = callPackage ../development/python-modules/cx-freeze { };
 
+  cx-logging = callPackage ../development/python-modules/cx-logging { };
+
   cx-oracle = callPackage ../development/python-modules/cx-oracle { };
 
   cxxfilt = callPackage ../development/python-modules/cxxfilt { };
