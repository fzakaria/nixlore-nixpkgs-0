From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] yacron: init at 0.19.0
Date: Sat, 02 May 2026 16:41:39 +0000
Message-ID: <515907.patch.17fff95e654f@nixpkgs.nixlore.dev>
In-Reply-To: <515907@nixpkgs.nixlore.dev>
References: <515907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515907/commits/17fff95e654f5fc9960e2fa16d6306bd76d30cd1
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 .../python-modules/yacron/default.nix         | 83 +++++++++++++++++++
 .../yacron/sentry-sdk-transport-compat.patch  | 21 +++++
 pkgs/top-level/python-packages.nix            |  1 +
 3 files changed, 105 insertions(+)
 create mode 100644 pkgs/development/python-modules/yacron/default.nix
 create mode 100644 pkgs/development/python-modules/yacron/sentry-sdk-transport-compat.patch

diff --git a/pkgs/development/python-modules/yacron/default.nix b/pkgs/development/python-modules/yacron/default.nix
new file mode 100644
index 000000000000..e8aab9fe615e
--- /dev/null
+++ b/pkgs/development/python-modules/yacron/default.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  pytest-asyncio,
+  pytestCheckHook,
+  aiohttp,
+  aiosmtplib,
+  parse-crontab,
+  jinja2,
+  pytz,
+  ruamel-yaml,
+  sentry-sdk,
+  strictyaml,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "yacron";
+  version = "0.19.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "gjcarneiro";
+    repo = "yacron";
+    tag = finalAttrs.version;
+    hash = "sha256-y9yr4EFzlB7dhLtT+LzQfXPOpKcsl+dQ+TUirkny4Tw=";
+  };
+
+  patches = [ ./sentry-sdk-transport-compat.patch ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-quiet '"setuptools_scm", "pytest-runner"' '"setuptools_scm"'
+  '';
+
+  pythonRelaxDeps = [
+    "crontab"
+    "ruamel.yaml"
+  ];
+
+  pythonRemoveDeps = [
+    "pytest-runner"
+  ];
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    aiohttp
+    aiosmtplib
+    parse-crontab
+    jinja2
+    pytz
+    ruamel-yaml
+    sentry-sdk
+    strictyaml
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "yacron" ];
+
+  meta = {
+    description = "Cron replacement for Docker containers";
+    longDescription = ''
+      Yacron is a modern cron replacement that is designed to be run
+      inside Docker containers. It handles emails, timeouts, and metrics.
+    '';
+    homepage = "https://github.com/gjcarneiro/yacron";
+    changelog = "https://github.com/gjcarneiro/yacron/blob/${finalAttrs.version}/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
diff --git a/pkgs/development/python-modules/yacron/sentry-sdk-transport-compat.patch b/pkgs/development/python-modules/yacron/sentry-sdk-transport-compat.patch
new file mode 100644
index 000000000000..9f98e00cf2a1
--- /dev/null
+++ b/pkgs/development/python-modules/yacron/sentry-sdk-transport-compat.patch
@@ -0,0 +1,21 @@
+diff --git a/tests/test_job.py b/tests/test_job.py
+--- a/tests/test_job.py
++++ b/tests/test_job.py
+@@ -373,11 +373,17 @@
+     class FakeSentryTransport:
+         def __init__(self, *args, **kwargs):
+             self.args = args
++            self.parsed_dsn = None
+             self.kwargs = kwargs
+             self.messages_sent = []
+ 
+         def capture_event(self, event_opt):
+             self.messages_sent.append(event_opt)
++
++        def capture_envelope(self, envelope):
++            event = envelope.get_event()
++            if event is not None:
++                self.messages_sent.append(event)
+ 
+         def kill(self):
+             pass
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 702ac02f6cd2..328a42c4158c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22981,6 +22981,7 @@ self: super: with self; {
 
   xxhash = callPackage ../development/python-modules/xxhash { };
 
+  yacron = callPackage ../development/python-modules/yacron { };
   xyzservices = callPackage ../development/python-modules/xyzservices { };
 
   yabadaba = callPackage ../development/python-modules/yabadaba { };
