From: "Al Johri" <al.johri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] awscli2: 2.36.31 -> 2.39.3
Date: Fri, 30 Oct 2026 19:57:38 +0000
Message-ID: <581111.patch.55fb5ffc0aa2@nixpkgs.nixlore.dev>
In-Reply-To: <581111@nixpkgs.nixlore.dev>
References: <581111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581111/commits/55fb5ffc0aa2c67e1892dc2f94737fe73960615a
X-GitHub-Login: AlJohri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skip tests/blackbox, which needs the unpackaged localstub mock server, and
one test that creates an awscrt S3 client and needs the system trust store.

Changelog: https://github.com/aws/aws-cli/blob/2.39.3/CHANGELOG.rst

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/aw/awscli2/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
index 3cc298efba18..8f3ce1ef68a4 100644
--- a/pkgs/by-name/aw/awscli2/package.nix
+++ b/pkgs/by-name/aw/awscli2/package.nix
@@ -54,14 +54,14 @@ let
 in
 py.pkgs.buildPythonApplication (finalAttrs: {
   pname = "awscli2";
-  version = "2.36.31"; # N.B: if you change this, check if overrides are still up-to-date
+  version = "2.39.3"; # N.B: if you change this, check if overrides are still up-to-date
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-cli";
     tag = finalAttrs.version;
-    hash = "sha256-OTLezXSBAlgyrd7O8MGWsylBSOYxb01ljINbpLhLWDE=";
+    hash = "sha256-HEQ73GYAi/MS24mNYoC3Cth4fZcLw5Q8hV7/ZF0GByU=";
   };
 
   postPatch = ''
@@ -165,6 +165,9 @@ py.pkgs.buildPythonApplication (finalAttrs: {
     # Integration tests require networking
     "tests/integration"
 
+    # Needs localstub, a mock server that is not packaged
+    "tests/blackbox"
+
     # Disable slow tests (only run unit tests)
     "tests/backends"
     "tests/functional"
@@ -175,6 +178,9 @@ py.pkgs.buildPythonApplication (finalAttrs: {
     "test_is_socket"
     "test_is_special_file_warning"
 
+    # Creates an awscrt S3 client, which needs the system trust store
+    "test_upper_bound_matches_what_awscrt_accepts"
+
     # Disable slow tests
     "test_details_disabled_for_choice_wo_details"
   ];
