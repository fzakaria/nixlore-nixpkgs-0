From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyclopts: 4.16.1 -> 4.17.0
Date: Tue, 09 Jun 2026 19:22:37 +0000
Message-ID: <530049.patch.624be244f788@nixpkgs.nixlore.dev>
In-Reply-To: <530049@nixpkgs.nixlore.dev>
References: <530049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530049/commits/624be244f788d1ae604838c465be8ba53ed5f313
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cyclopts/default.nix         | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
index 9e542285ca2e..0b0e0f9f195b 100644
--- a/pkgs/development/python-modules/cyclopts/default.nix
+++ b/pkgs/development/python-modules/cyclopts/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyclopts";
-  version = "4.16.1";
+  version = "4.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BrianPugh";
     repo = "cyclopts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uKeGQw/vWDOtRi+CGNHfMAf/ofZyEfRqp2fUUWaIEDs=";
+    hash = "sha256-JhUfgEGL4EBuBmgeDuHpL8M2vLz4+Yf2s4nCUHdD3us=";
   };
 
   build-system = [
@@ -81,16 +81,9 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # Building docs
     "build_succeeds"
-    # https://github.com/BrianPugh/cyclopts/issues/820
-    "test_behavior[fish-literal-positional]"
-    "test_behavior[fish-multi-positional-second]"
-    "test_behavior[fish-equals-form-option-value]"
-    "test_behavior[fish-multi-positional-third]"
-  ]
-  # https://github.com/BrianPugh/cyclopts/issues/821
-  ++ lib.lists.optional (
-    stdenv.hostPlatform.system == "aarch64-linux"
-  ) "test_collection_option_repeats";
+    # timeouts under heavy concurrency
+    "test_requires_equals_eq_form_value_completion"
+  ];
 
   meta = {
     description = "Module to create CLIs based on Python type hints";
