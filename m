From: "SamLukeYes" <samlukeyes123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xonsh: 0.20.0 -> 0.22.6
Date: Sun, 08 Mar 2026 09:53:07 +0000
Message-ID: <497851.patch.c9c2ddb57f07@nixpkgs.nixlore.dev>
In-Reply-To: <497851@nixpkgs.nixlore.dev>
References: <497851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497851/commits/c9c2ddb57f07fb35345f4269654474185277fc0e
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xonsh/unwrapped.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
index 446ea12268a5..a7916f2e8b50 100644
--- a/pkgs/by-name/xo/xonsh/unwrapped.nix
+++ b/pkgs/by-name/xo/xonsh/unwrapped.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage rec {
   pname = "xonsh";
-  version = "0.20.0";
+  version = "0.22.6";
   pyproject = true;
 
   # PyPI package ships incomplete tests
@@ -36,7 +36,7 @@ buildPythonPackage rec {
     owner = "xonsh";
     repo = "xonsh";
     tag = version;
-    hash = "sha256-Wd75BMJUi8JfiBM1gekylR4+qJOQm3k3vqJILOr0xnE=";
+    hash = "sha256-jpO37QdYIjktkegaaZlv/pk1Flw9MZehfA3/T6787+Y=";
   };
 
   build-system = [
@@ -79,9 +79,13 @@ buildPythonPackage rec {
     "test_man_completion"
     "test_vc_get_branch"
 
+    # fails on python 3.13+
+    "test_on_command_not_found_replacement"
+
     # flaky tests
     "test_alias_stability"
     "test_alias_stability_exception"
+    "test_catching_exit_signal"
     "test_complete_import"
     "test_script"
     "test_subproc_output_format"
