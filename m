From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] newrelic-telemetry-sdk: init at 1.5.0
Date: Sat, 02 May 2026 16:41:36 +0000
Message-ID: <515907.patch.d9d25b5435c3@nixpkgs.nixlore.dev>
In-Reply-To: <515907@nixpkgs.nixlore.dev>
References: <515907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515907/commits/d9d25b5435c39d92a044b352913981d77d3d153c
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../newrelic-telemetry-sdk/default.nix        | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/newrelic-telemetry-sdk/default.nix

diff --git a/pkgs/development/python-modules/newrelic-telemetry-sdk/default.nix b/pkgs/development/python-modules/newrelic-telemetry-sdk/default.nix
new file mode 100644
index 000000000000..485fff08153e
--- /dev/null
+++ b/pkgs/development/python-modules/newrelic-telemetry-sdk/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  urllib3,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "newrelic-telemetry-sdk";
+  version = "0.9.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "newrelic";
+    repo = "newrelic-telemetry-sdk-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0/6JqDbexo3olQHchzi+OMA8eFhP4ZqGsRJ67PCrA9c=";
+  };
+
+  postPatch = ''
+    sed -i 's/strict=True,//g' src/newrelic_telemetry_sdk/client.py
+    substituteInPlace pyproject.toml \
+      --replace-fail 'setuptools_scm>=3.2,<9' 'setuptools_scm>=3.2'
+  '';
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  pythonRelaxDeps = [
+    "urllib3"
+  ];
+
+  dependencies = [
+    urllib3
+  ];
+
+  doCheck = false; # Tests require network or use outdated doctests
+
+  pythonImportsCheck = [ "newrelic_telemetry_sdk" ];
+
+  meta = {
+    description = "Telemetry SDK for New Relic";
+    longDescription = ''
+      The New Relic Telemetry SDK for Python provides the underlying
+      primitives for sending telemetry data to New Relic using the
+      Telemetry-SDK framework.
+    '';
+    homepage = "https://github.com/newrelic/newrelic-telemetry-sdk-python";
+    changelog = "https://github.com/newrelic/newrelic-telemetry-sdk-python/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7f7862bfaf54..e61cda7ba06b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12093,6 +12093,8 @@ self: super: with self; {
 
   newrelic = callPackage ../development/python-modules/newrelic { };
 
+  newrelic-telemetry-sdk = callPackage ../development/python-modules/newrelic-telemetry-sdk { };
+
   newspaper3k = callPackage ../development/python-modules/newspaper3k { };
 
   newversion = callPackage ../development/python-modules/newversion { };
