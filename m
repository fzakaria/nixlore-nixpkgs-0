From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.splitzip, splitzip: init at 0.3.0
Date: Wed, 10 Jun 2026 18:27:02 +0000
Message-ID: <530460.patch.236b298f64d3@nixpkgs.nixlore.dev>
In-Reply-To: <530460@nixpkgs.nixlore.dev>
References: <530460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530460/commits/236b298f64d3a9de74cbb9dbfb0840c2d5fe61d0
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: nix-init
---
 pkgs/by-name/sp/splitzip/package.nix          |  2 +
 .../python-modules/splitzip/default.nix       | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/sp/splitzip/package.nix
 create mode 100644 pkgs/development/python-modules/splitzip/default.nix

diff --git a/pkgs/by-name/sp/splitzip/package.nix b/pkgs/by-name/sp/splitzip/package.nix
new file mode 100644
index 000000000000..0bf51890ec56
--- /dev/null
+++ b/pkgs/by-name/sp/splitzip/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.splitzip
diff --git a/pkgs/development/python-modules/splitzip/default.nix b/pkgs/development/python-modules/splitzip/default.nix
new file mode 100644
index 000000000000..4361f3a449e2
--- /dev/null
+++ b/pkgs/development/python-modules/splitzip/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+  versionCheckHook,
+  which,
+  mypy,
+  pytest,
+  pytest-cov,
+  ruff,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "splitzip";
+  version = "0.3.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "twwat";
+    repo = "splitzip";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OwC31MyTuHAcGX81WYnUKVNa6nKQKmr7M8Vlx2jkzCE=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  optional-dependencies = {
+    dev = [
+      mypy
+      pytest
+      pytest-cov
+      ruff
+    ];
+  };
+
+  postPatch = ''
+    # See upstream issue https://github.com/twwat/splitzip/issues/1
+    sed -i 's/^__version__ = .*$/__version__ = __import__("importlib.metadata", globals(), locals()).metadata.version("splitzip")/' src/splitzip/__init__.py
+  '';
+
+  pythonImportsCheck = [
+    "splitzip"
+  ];
+
+  nativeInstallCheckInputs = [
+    pytestCheckHook
+    versionCheckHook
+    which
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Pure Python library/utility to create split ZIP archives compatible with Windows Explorer, 7-Zip, and standard unzip";
+    homepage = "https://github.com/twwat/splitzip";
+    changelog = "https://github.com/twwat/splitzip/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      ShamrockLee
+    ];
+    mainProgram = "splitzip";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 921e63b948ed..01352f08a62a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18658,6 +18658,8 @@ self: super: with self; {
 
   splinter = callPackage ../development/python-modules/splinter { };
 
+  splitzip = callPackage ../development/python-modules/splitzip { };
+
   splunk-sdk = callPackage ../development/python-modules/splunk-sdk { };
 
   spotapi = callPackage ../development/python-modules/spotapi { };
