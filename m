From: "Ben Brown" <ben@demerara.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.detect-secrets: disable tests for optional dependencies
Date: Tue, 21 Jul 2026 13:12:49 +0000
Message-ID: <544215.patch.340d0ca38ef4@nixpkgs.nixlore.dev>
In-Reply-To: <544215@nixpkgs.nixlore.dev>
References: <544215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544215/commits/340d0ca38ef4ab35fbcb4b4974b4ec24bcfd36fe
X-GitHub-Login: benjamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/detect-secrets/default.nix        | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/detect-secrets/default.nix b/pkgs/development/python-modules/detect-secrets/default.nix
index 2b5e7229b48e..9a705caca43b 100644
--- a/pkgs/development/python-modules/detect-secrets/default.nix
+++ b/pkgs/development/python-modules/detect-secrets/default.nix
@@ -65,8 +65,20 @@ buildPythonPackage rec {
     "test_make_decisions"
     "test_saves_to_baseline"
     "test_start_halfway"
+  ]
+  ++ lib.optionals (!withGibberish) [
+    "test_load_and_output"
+    "test_quit_if_baseline_is_changed_but_not_staged"
   ];
 
+  disabledTestPaths =
+    lib.optionals (!withGibberish) [
+      "tests/filters/gibberish_filter_test.py"
+    ]
+    ++ lib.optionals (!withWordList) [
+      "tests/filters/wordlist_filter_test.py"
+    ];
+
   pythonImportsCheck = [ "detect_secrets" ];
 
   meta = {
