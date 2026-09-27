From: "Dennis Bogers" <dennis@bogers.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.parse-crontab: init at 1.0.5
Date: Sun, 27 Sep 2026 18:06:55 +0000
Message-ID: <567581.patch.09bdaafef698@nixpkgs.nixlore.dev>
In-Reply-To: <567581@nixpkgs.nixlore.dev>
References: <567581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567581/commits/09bdaafef698008ccb94fc7556107f0f54914f39
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5)
(cherry picked from commit 254d9718be36b8e2fe8aee376829aa3feb1032b1)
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
index a677bae4d627..08c4db1dccb7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12290,6 +12290,8 @@ self: super: with self; {
 
   parse = callPackage ../development/python-modules/parse { };
 
+  parse-crontab = callPackage ../development/python-modules/parse-crontab { };
+
   parse-type = callPackage ../development/python-modules/parse-type { };
 
   parsedatetime = callPackage ../development/python-modules/parsedatetime { };
