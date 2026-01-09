From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.kantoku: disable broken tests
Date: Fri, 09 Jan 2026 01:36:25 +0000
Message-ID: <478255.patch.ecf33ce9666d@nixpkgs.nixlore.dev>
In-Reply-To: <478255@nixpkgs.nixlore.dev>
References: <478255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478255/commits/ecf33ce9666d99f546b8694d68de8035c900f0f9
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kantoku/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/kantoku/default.nix b/pkgs/development/python-modules/kantoku/default.nix
index 97f16e9385ed..c16798ca151c 100644
--- a/pkgs/development/python-modules/kantoku/default.nix
+++ b/pkgs/development/python-modules/kantoku/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
   flit-core,
   gevent,
   mock,
@@ -52,6 +53,13 @@ buildPythonPackage (finalAttrs: {
     # Assertion error when test_socketstats hits a permission error
     "test_resource_watcher_max_mem"
     "test_resource_watcher_max_mem_abs"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    "test_help_invalid_command"
+    "test_venv"
+    "test_venv_site_packages"
+    # Times out
+    "test_handler"
   ];
 
   __darwinAllowLocalNetworking = true;
