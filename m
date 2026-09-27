From: "Dennis Bogers" <dennis@bogers.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Packages.rq-scheduler: init at 0.14.0
Date: Sun, 27 Sep 2026 18:06:58 +0000
Message-ID: <567581.patch.8df5a02b0583@nixpkgs.nixlore.dev>
In-Reply-To: <567581@nixpkgs.nixlore.dev>
References: <567581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567581/commits/8df5a02b0583564fe31892f8da7a6927d8ed5fa9
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5)
(cherry picked from commit e0b44fe838594b1b71f6c7b1d583107f0e057745)
---
 .../python-modules/rq-scheduler/default.nix   | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/rq-scheduler/default.nix

diff --git a/pkgs/development/python-modules/rq-scheduler/default.nix b/pkgs/development/python-modules/rq-scheduler/default.nix
new file mode 100644
index 000000000000..a9aa22175fb8
--- /dev/null
+++ b/pkgs/development/python-modules/rq-scheduler/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  freezegun,
+  parse-crontab,
+  python-dateutil,
+  rq,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "rq-scheduler";
+  version = "0.14.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-LVoUoashf4aTGE66of4Dg47cvHC092VychwLMwWM0CM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    freezegun
+    parse-crontab
+    python-dateutil
+    rq
+  ];
+
+  # tests require a running Redis server
+  doCheck = false;
+
+  pythonImportsCheck = [ "rq_scheduler" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Job scheduling capabilities for RQ (Redis Queue)";
+    homepage = "https://github.com/rq/rq-scheduler";
+    changelog = "https://github.com/rq/rq-scheduler/releases/tag/v${lib.versions.majorMinor finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ denzonl ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 066c20a86c59..f77369f58b37 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17350,6 +17350,8 @@ self: super: with self; {
 
   rq = callPackage ../development/python-modules/rq { };
 
+  rq-scheduler = callPackage ../development/python-modules/rq-scheduler { };
+
   rrdtool = callPackage ../development/python-modules/rrdtool { };
 
   rsa = callPackage ../development/python-modules/rsa { };
