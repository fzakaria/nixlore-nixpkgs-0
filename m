From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] newrelic: init at 9.10.0
Date: Sat, 02 May 2026 16:41:35 +0000
Message-ID: <515907.patch.d297678a5524@nixpkgs.nixlore.dev>
In-Reply-To: <515907@nixpkgs.nixlore.dev>
References: <515907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515907/commits/d297678a5524a407231abe4a5cb7baad953ba140
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 .../python-modules/newrelic/default.nix       | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/newrelic/default.nix

diff --git a/pkgs/development/python-modules/newrelic/default.nix b/pkgs/development/python-modules/newrelic/default.nix
new file mode 100644
index 000000000000..f862abf75f03
--- /dev/null
+++ b/pkgs/development/python-modules/newrelic/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "newrelic";
+  version = "12.1.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "newrelic";
+    repo = "newrelic-python-agent";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qxdMgMyG4t3md6eZ9NB6gXmYSk6OzvxijQAXbdJeSPg=";
+  };
+
+  postPatch = ''
+    sed -i 's/setuptools_scm>=6.4,<10/setuptools_scm/g' setup.py
+    sed -i 's/setuptools_scm>=6.4,<10/setuptools_scm/g' pyproject.toml
+    sed -i '/scripts=\["scripts\/newrelic-admin"\],/d' setup.py
+  '';
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  pythonRelaxDeps = [
+    "setuptools_scm"
+  ];
+
+  doCheck = false; # Tests require a real newrelic account and external services
+
+  pythonImportsCheck = [ "newrelic" ];
+
+  meta = {
+    description = "Agent for the New Relic performance monitoring service";
+    longDescription = ''
+      The New Relic Python Agent enables instrumentation of Python applications.
+    '';
+    homepage = "https://github.com/newrelic/newrelic-python-agent";
+    changelog = "https://docs.newrelic.com/docs/release-notes/agent-release-notes/python-release-notes/python-agent-${
+      lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version
+    }";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 319c2b92a8b6..7f7862bfaf54 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12091,6 +12091,8 @@ self: super: with self; {
 
   newick = callPackage ../development/python-modules/newick { };
 
+  newrelic = callPackage ../development/python-modules/newrelic { };
+
   newspaper3k = callPackage ../development/python-modules/newspaper3k { };
 
   newversion = callPackage ../development/python-modules/newversion { };
