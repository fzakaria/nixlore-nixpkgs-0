From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickable: 8.9.0 -> 8.10.0
Date: Sat, 19 Sep 2026 23:08:52 +0000
Message-ID: <565067.patch.9eff1ead02e7@nixpkgs.nixlore.dev>
In-Reply-To: <565067@nixpkgs.nixlore.dev>
References: <565067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565067/commits/9eff1ead02e7ce5ac32d35b4c31d80c2d06b3216
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OPNA2608 <opna2608@protonmail.com>
---
 pkgs/by-name/cl/clickable/package.nix | 28 ++-------------------------
 1 file changed, 2 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/cl/clickable/package.nix b/pkgs/by-name/cl/clickable/package.nix
index 329d0742d1a9..f0b2f1cbc9fa 100644
--- a/pkgs/by-name/cl/clickable/package.nix
+++ b/pkgs/by-name/cl/clickable/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "clickable";
-  version = "8.9.0";
+  version = "8.10.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "clickable";
     repo = "clickable";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-hrtAx/RKBlVf8cguPAGd55/m0D6YLu678f+aqeIzRos=";
+    hash = "sha256-OCwGaV4IsX2Tcd8vcCZ+hYrCHuq9ADm3O81UdH3roAA=";
   };
 
   __structuredAttrs = true;
@@ -48,30 +48,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # Expects /tmp to exist and not be a symlink
     # https://gitlab.com/clickable/clickable/-/issues/479
     "TestReviewCommand and test_run and not test_run_with_path_arg"
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isx86_64) [
-    # pytest's lack of exact nodeid matching or deselecting makes it impossible to nicely disable just
-    # test_architectures.py::TestArchitectures::test_arch (infix matching makes test_arch match test_architectures.py).
-    # Have to `or` for every other TestArchitectures test and then `not` that.
-    # What we want to disable: test_arch & test_restricted_arch
-    # Reason: they hardcode amd64
-    "TestArchitectures and not (${
-      lib.strings.concatStringsSep " or " [
-        "test_arch_agnostic"
-        "test_default_arch"
-        "test_fail_arch_agnostic"
-        "test_fail_in_restricted_arch"
-        "test_restricted_arch_env"
-      ]
-    })"
-
-    # no -ide images on non-x86_64
-    # https://gitlab.com/clickable/clickable/-/issues/478
-    "TestIdeQtCreatorCommand and test_command_overrided"
-    "TestIdeQtCreatorCommand and test_init_cmake_project"
-    "TestIdeQtCreatorCommand and test_initialize_qtcreator_conf"
-    "TestIdeQtCreatorCommand and test_project_pre_configured"
-    "TestIdeQtCreatorCommand and test_recurse_replace"
   ];
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
