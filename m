From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/76] python3Packages.telnetlib3: init at 4.0.1
Date: Mon, 30 Mar 2026 05:26:33 +0000
Message-ID: <504899.patch.22b2d4087016@nixpkgs.nixlore.dev>
In-Reply-To: <504899@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899/commits/22b2d408701670e513577c2b329cb746bc8675fd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/telnetlib3/default.nix     | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/python-modules/telnetlib3/default.nix

diff --git a/pkgs/development/python-modules/telnetlib3/default.nix b/pkgs/development/python-modules/telnetlib3/default.nix
new file mode 100644
index 000000000000..2f110d75bba3
--- /dev/null
+++ b/pkgs/development/python-modules/telnetlib3/default.nix
@@ -0,0 +1,69 @@
+{
+  addBinToPathHook,
+  blessed,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  lib,
+  pexpect,
+  prettytable,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytest-timeout,
+  pytest-xdist,
+  pytestCheckHook,
+  trustme,
+  wcwidth,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "telnetlib3";
+  version = "4.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jquast";
+    repo = "telnetlib3";
+    tag = finalAttrs.version;
+    hash = "sha256-dKvdg+1l7qRyc7COR0U6SKbrp5uJRtc4wsDPQEAkXZ8=";
+  };
+
+  build-system = [ hatchling ];
+
+  pythonRelaxDeps = [
+    "wcwidth"
+  ];
+
+  dependencies = [
+    blessed
+    wcwidth
+  ];
+
+  optional-dependencies = {
+    extras = [
+      prettytable
+      # FIXME package ucs-detect
+    ];
+  };
+
+  pythonImportsCheck = [ "telnetlib3" ];
+
+  nativeCheckInputs = [
+    addBinToPathHook
+    pexpect
+    pytest-asyncio
+    pytest-cov-stub
+    pytest-timeout
+    pytest-xdist
+    pytestCheckHook
+    trustme
+  ];
+
+  meta = {
+    changelog = "https://github.com/jquast/telnetlib3/blob/${finalAttrs.src.tag}/docs/history.rst";
+    description = "Feature-rich Telnet Server, Client, and Protocol library for Python";
+    homepage = "https://github.com/jquast/telnetlib3";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62f1694ede0a..ba92ec60036e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18994,6 +18994,8 @@ self: super: with self; {
 
   tellduslive = callPackage ../development/python-modules/tellduslive { };
 
+  telnetlib3 = callPackage ../development/python-modules/telnetlib3 { };
+
   teltasync = callPackage ../development/python-modules/teltasync { };
 
   temescal = callPackage ../development/python-modules/temescal { };
