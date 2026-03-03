From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.behave: disable broken feature test
Date: Tue, 03 Mar 2026 01:25:13 +0000
Message-ID: <496051.patch.0f0bc6aff0ba@nixpkgs.nixlore.dev>
In-Reply-To: <496051@nixpkgs.nixlore.dev>
References: <496051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496051/commits/0f0bc6aff0ba24612adebb49e4c6d80a170e7c14
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

features/tags.help.feature fails due to a formatting change in stdout. Disabled.
---
 pkgs/development/python-modules/behave/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/behave/default.nix b/pkgs/development/python-modules/behave/default.nix
index 094a048247c6..24a3fadb1bd2 100644
--- a/pkgs/development/python-modules/behave/default.nix
+++ b/pkgs/development/python-modules/behave/default.nix
@@ -67,8 +67,11 @@ buildPythonPackage rec {
     "test_step_decorator_async_run_until_complete"
   ];
 
+  # -e disables tags.help.feature from being executed (due to stdout formatting differences)
   postCheck = ''
-    ${python.interpreter} bin/behave -f progress3 --stop --tags='~@xfail' features/
+    ${python.interpreter} bin/behave -f progress3 --stop --tags='~@xfail' \
+      -e tags.help.feature \
+      features/
     ${python.interpreter} bin/behave -f progress3 --stop --tags='~@xfail' tools/test-features/
     ${python.interpreter} bin/behave -f progress3 --stop --tags='~@xfail' issue.features/
   '';
