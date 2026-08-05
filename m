From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python314Packages.python-jenkins: clean up failing tests
Date: Wed, 05 Aug 2026 14:08:15 +0000
Message-ID: <549548.patch.415f06628bca@nixpkgs.nixlore.dev>
In-Reply-To: <549548@nixpkgs.nixlore.dev>
References: <549548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549548/commits/415f06628bca997b28e5aac702416b4f630c62b8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-jenkins/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-jenkins/default.nix b/pkgs/development/python-modules/python-jenkins/default.nix
index 85ee49cea231..6c0edc0c21d9 100644
--- a/pkgs/development/python-modules/python-jenkins/default.nix
+++ b/pkgs/development/python-modules/python-jenkins/default.nix
@@ -55,10 +55,7 @@ buildPythonPackage rec {
     multiprocess
   ];
   checkPhase = ''
-    # Skip tests that fail due to setuptools>=66.0.0 rejecting PEP 440
-    # non-conforming versions. See
-    # https://github.com/pypa/setuptools/issues/2497 for details.
-    stestr run -E "tests.test_plugins.(PluginsTestScenarios.test_plugin_version_comparison|PluginsTestScenarios.test_plugin_version_object_comparison|PluginsTest.test_plugin_equal|PluginsTest.test_plugin_not_equal)"
+    stestr run
   '';
 
   meta = {
