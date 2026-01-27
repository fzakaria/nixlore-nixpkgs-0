From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] clickable: Skip test that expects /tmp to never be symlink
Date: Tue, 27 Jan 2026 00:49:28 +0000
Message-ID: <484245.patch.89071ed8e046@nixpkgs.nixlore.dev>
In-Reply-To: <484245@nixpkgs.nixlore.dev>
References: <484245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484245/commits/89071ed8e0461f9579788b17f196710e745249f5
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on Darwin.
---
 pkgs/by-name/cl/clickable/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clickable/package.nix b/pkgs/by-name/cl/clickable/package.nix
index d0659f21c84d..9b8b9f6a837d 100644
--- a/pkgs/by-name/cl/clickable/package.nix
+++ b/pkgs/by-name/cl/clickable/package.nix
@@ -21,6 +21,8 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-W6NPZ5uP7wGjgyA+Nv2vpmshKWny2CCSrn/Gaoi7Pr4=";
   };
 
+  __structuredAttrs = true;
+
   build-system = [ python3Packages.setuptools ];
 
   dependencies = with python3Packages; [
@@ -40,14 +42,18 @@ python3Packages.buildPythonApplication rec {
   ];
 
   disabledTests =
-    # Tests require running docker daemon
     [
+      # Require running docker daemon
       "test_cpp_plugin"
       "test_godot_plugin"
       "test_html"
       "test_python"
       "test_qml_only"
       "test_rust"
+
+      # Expects /tmp to exist and not be a symlink
+      # https://gitlab.com/clickable/clickable/-/issues/479
+      "TestReviewCommand and test_run and not test_run_with_path_arg"
     ]
     # Tests do not work on non-amd64 platforms
     ++ lib.optionals (!stdenv.hostPlatform.isx86_64) [
