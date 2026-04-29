From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lychee.tests.fail-emptyDirectory: fix
Date: Wed, 29 Apr 2026 08:45:14 +0000
Message-ID: <514684.patch.e6b8b50ab472@nixpkgs.nixlore.dev>
In-Reply-To: <514684@nixpkgs.nixlore.dev>
References: <514684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514684/commits/e6b8b50ab47213ab5ccb77d8c40a9085c080587a
X-GitHub-Login: thomas-zahner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The textual output format changed in the last update, so let's
switch this to JSON, so that it's less likely to be affected by
similar kinds of changes going forward.
---
 .../ly/lychee/tests/fail-emptyDirectory.nix   | 31 ++++++++++++++-----
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ly/lychee/tests/fail-emptyDirectory.nix b/pkgs/by-name/ly/lychee/tests/fail-emptyDirectory.nix
index e59fc9852fa9..d375679d8bca 100644
--- a/pkgs/by-name/ly/lychee/tests/fail-emptyDirectory.nix
+++ b/pkgs/by-name/ly/lychee/tests/fail-emptyDirectory.nix
@@ -2,6 +2,7 @@
   runCommand,
   testers,
   emptyDirectory,
+  jq,
 }:
 let
   sitePkg = runCommand "site" { } ''
@@ -19,14 +20,30 @@ let
       # cannot check URI: InvalidUrlRemap("The remapping pattern must produce a valid URL, but it is not: /nix/store/4d0ix...empty-directory/foo
       "https://example.com" = emptyDirectory;
     };
+    extraArgs = [
+      "--format"
+      "json"
+      "--output"
+      "${placeholder "out"}"
+    ];
   };
 
   failure = testers.testBuildFailure check;
 in
-runCommand "link-check-fail" { inherit failure; } ''
-  # The details of the message might change, but we have to make sure the
-  # correct error is reported, so that we know it's not something else that
-  # went wrong.
-  grep 'empty-directory/foo.*Cannot find file' $failure/testBuildFailure.log >/dev/null
-  touch $out
-''
+runCommand "link-check-fail"
+  {
+    nativeBuildInputs = [ jq ];
+    inherit failure;
+  }
+  ''
+    # The details of the message might change, but we have to make sure the
+    # correct error is reported, so that we know it's not something else that
+    # went wrong.
+    jq -e '.error_map | to_entries[] | .value[] | select(.url | test("empty-directory/foo")) | .status.text | test("File not found")' $failure/result > /dev/null || {
+      echo Lychee output:
+      jq . $failure/result
+      echo 'Did not find expected error in JSON output. Adjust test if behavior is acceptable. It should find the broken link to non-existent `foo`.'
+      exit 1
+    }
+    touch $out
+  ''
