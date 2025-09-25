From: "Louis Thevenet" <louis.tvnt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yek: 0.21.0 -> 0.25.0
Date: Thu, 25 Sep 2025 14:26:41 +0000
Message-ID: <446050.patch.fda4c6c55197@nixpkgs.nixlore.dev>
In-Reply-To: <446050@nixpkgs.nixlore.dev>
References: <446050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446050/commits/fda4c6c55197c2bd500197b145b7a6cc83083b2b
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ye/yek/package.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ye/yek/package.nix b/pkgs/by-name/ye/yek/package.nix
index 23fe911c5e3f..d4df6f721c16 100644
--- a/pkgs/by-name/ye/yek/package.nix
+++ b/pkgs/by-name/ye/yek/package.nix
@@ -8,7 +8,7 @@
   versionCheckHook,
 }:
 let
-  version = "0.21.0";
+  version = "0.25.0";
 in
 rustPlatform.buildRustPackage {
   pname = "yek";
@@ -18,25 +18,21 @@ rustPlatform.buildRustPackage {
     owner = "bodo-run";
     repo = "yek";
     tag = "v${version}";
-    hash = "sha256-GAG5SCcxWL0JbngE2oOadVhOt2ppep6rIbYjIF2y3jI=";
+    hash = "sha256-6yHQyl4UnRQlmWkBbAvUEBZnrHW3GsrrFZyOU+p3mjE=";
   };
 
-  cargoHash = "sha256-uShKrH4fdLDJX4ZX0TWXCyFctEH0C98B/STY9j6aH8A=";
+  cargoHash = "sha256-WheN8rk/LwKTVg0mDorbXGBvojISSu1KtknFkWmpLMk=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
 
   env.OPENSSL_NO_VENDOR = 1;
 
-  checkFlags = [
-    # Tests with git fail
-    "--skip=e2e_tests::test_git_boost_config"
-    "--skip=e2e_tests::test_git_integration"
-    "--skip=lib_tests::test_serialize_repo_with_git"
-    "--skip=priority_tests::test_get_recent_commit_times_empty_repo"
-    "--skip=priority_tests::test_get_recent_commit_times_with_git"
-    "--skip=priority_tests::test_get_recent_commit_times_git_failure"
-  ];
+  # Tests using git fail
+  # Skipping individual checks causes failure as `--skip` flags
+  # end up passed to executable
+  # > error: unexpected argument '--skip' found
+  doCheck = false;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
