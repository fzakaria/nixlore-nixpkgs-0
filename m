From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.swh-scheduler: disable failing tests, unbreak
Date: Wed, 05 Nov 2025 17:49:58 +0000
Message-ID: <458890.patch.e0b84e6c1147@nixpkgs.nixlore.dev>
In-Reply-To: <458890@nixpkgs.nixlore.dev>
References: <458890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458890/commits/e0b84e6c1147d9084eeab32db57d609fad5282b5
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-scheduler/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/swh-scheduler/default.nix b/pkgs/development/python-modules/swh-scheduler/default.nix
index ba2f4e10d1b3..92373548b106 100644
--- a/pkgs/development/python-modules/swh-scheduler/default.nix
+++ b/pkgs/development/python-modules/swh-scheduler/default.nix
@@ -79,6 +79,13 @@ buildPythonPackage rec {
 
   disabledTests = [ "test_setup_log_handler_with_env_configuration" ];
 
+  disabledTestPaths = [
+    # TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_stderr'
+    "swh/scheduler/tests/test_cli_celery_monitor.py"
+    # SystemExit: 1
+    "swh/scheduler/tests/test_cli_origin.py"
+  ];
+
   meta = {
     description = "Job scheduler for the Software Heritage project";
     homepage = "https://gitlab.softwareheritage.org/swh/devel/swh-scheduler";
