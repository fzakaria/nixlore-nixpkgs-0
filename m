From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] awscli2: 2.36.31 -> 2.38.1
Date: Sat, 10 Oct 2026 13:22:59 +0000
Message-ID: <572486.patch.daad1497fe87@nixpkgs.nixlore.dev>
In-Reply-To: <572486@nixpkgs.nixlore.dev>
References: <572486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572486/commits/daad1497fe87b7951a25ea9435c7e7996b76c019
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awscli2/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
index c36b017d65e7..6f970117c7c6 100644
--- a/pkgs/by-name/aw/awscli2/package.nix
+++ b/pkgs/by-name/aw/awscli2/package.nix
@@ -55,14 +55,14 @@ let
 in
 py.pkgs.buildPythonApplication rec {
   pname = "awscli2";
-  version = "2.36.31"; # N.B: if you change this, check if overrides are still up-to-date
+  version = "2.38.1"; # N.B: if you change this, check if overrides are still up-to-date
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-cli";
     tag = version;
-    hash = "sha256-OTLezXSBAlgyrd7O8MGWsylBSOYxb01ljINbpLhLWDE=";
+    hash = "sha256-GE8QpUdFmd1QqhtDwcVxGVcrGQH6ktXWlP8hVQiy7tc=";
   };
 
   postPatch = ''
@@ -165,6 +165,9 @@ py.pkgs.buildPythonApplication rec {
     # Integration tests require networking
     "tests/integration"
 
+    # Requires localstub
+    "tests/blackbox"
+
     # Disable slow tests (only run unit tests)
     "tests/backends"
     "tests/functional"
@@ -175,6 +178,9 @@ py.pkgs.buildPythonApplication rec {
     "test_is_socket"
     "test_is_special_file_warning"
 
+    # Requires a system TLS trust store
+    "test_upper_bound_matches_what_awscrt_accepts"
+
     # Disable slow tests
     "test_details_disabled_for_choice_wo_details"
   ];
