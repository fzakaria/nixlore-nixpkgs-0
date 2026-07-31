From: "Dennis Bogers" <dennis@bogers.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.parse-crontab: init at 1.0.5
Date: Fri, 31 Jul 2026 01:10:27 +0000
Message-ID: <547607.patch.254d9718be36@nixpkgs.nixlore.dev>
In-Reply-To: <547607@nixpkgs.nixlore.dev>
References: <547607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547607/commits/254d9718be36b8e2fe8aee376829aa3feb1032b1
X-GitHub-Login: DenzoNL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5)
---
 .../python-modules/parse-crontab/default.nix  | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/parse-crontab/default.nix

diff --git a/pkgs/development/python-modules/parse-crontab/default.nix b/pkgs/development/python-modules/parse-crontab/default.nix
new file mode 100644
index 000000000000..5bad43bffa1e
--- /dev/null
+++ b/pkgs/development/python-modules/parse-crontab/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  python-dateutil,
+  pytz,
+  nix-update-script,
+}:
+
+# Distributed on PyPI as "crontab"; not to be confused with python-crontab,
+# which is packaged as python3Packages.crontab and installs a module with the
+# same name.
+buildPythonPackage (finalAttrs: {
+  pname = "crontab";
+  version = "1.0.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "josiahcarlson";
+    repo = "parse-crontab";
+    tag = finalAttrs.version;
+    hash = "sha256-iZS4vkfp93BK5wp1S3qCg0bC7NcT7o5/nNMRI+SXTws=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    python-dateutil
+    pytz
+  ];
+
+  pythonImportsCheck = [ "crontab" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Parse crontab schedules and compute execution times";
+    homepage = "https://github.com/josiahcarlson/parse-crontab";
+    license = with lib.licenses; [
+      lgpl21Only
+      lgpl3Only
+    ];
+    maintainers = with lib.maintainers; [ denzonl ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9aff07bb77d4..987757f1a8cd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12829,6 +12829,8 @@ self: super: with self; {
 
   parse = callPackage ../development/python-modules/parse { };
 
+  parse-crontab = callPackage ../development/python-modules/parse-crontab { };
+
   parse-type = callPackage ../development/python-modules/parse-type { };
 
   parsedatetime = callPackage ../development/python-modules/parsedatetime { };
