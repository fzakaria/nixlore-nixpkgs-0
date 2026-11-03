From: "Tristin Stagg" <tristinstagg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bc-detect-secrets: disable two diff-scanning tests everywhere
Date: Tue, 03 Nov 2026 05:00:34 +0000
Message-ID: <582549.patch.e5b8371bdd63@nixpkgs.nixlore.dev>
In-Reply-To: <582549@nixpkgs.nixlore.dev>
References: <582549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582549/commits/e5b8371bdd63fea52d641ad10550dfaad88c8db7
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unidiff 1.0.1 changed how a "---" header is handled inside a "diff --git"
block (matiasb/python-unidiff#144, which fixed #143): it no longer starts a
new file while a git header is being processed. The fixture
test_data/sample.diff ends with a second "diff --git a/setup.py b/setup.py"
header whose "---"/"+++" pair names .secrets.baseline, so the parser still
has setup.py open when it reaches "+++ b/.secrets.baseline" and raises
UnidiffParseError("Target without source") from the long-standing target
check in patch.py. unidiff 1.0.0 parsed the same fixture as five files.

That fails two tests:

  tests/core/secrets_collection_test.py::TestScanDiff::test_filename_filters_are_invoked_first
  tests/core/secrets_collection_test.py::TestScanDiff::test_success

and with them every package that depends on python3Packages.bc-detect-secrets,
checkov among them ("1 dependency failed"). Both tests were already disabled
on Darwin (nixpkgs#578390); disable them unconditionally instead.

Assisted-by: pi:Qwen3.8-Flash-Yamz
---
 .../python-modules/bc-detect-secrets/default.nix           | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bc-detect-secrets/default.nix b/pkgs/development/python-modules/bc-detect-secrets/default.nix
index 485de9f764e5..8d5ca97b0290 100644
--- a/pkgs/development/python-modules/bc-detect-secrets/default.nix
+++ b/pkgs/development/python-modules/bc-detect-secrets/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   gibberish-detector,
@@ -61,8 +60,10 @@ buildPythonPackage (finalAttrs: {
     "TestGetFilesToScan"
     "TestLineNumberChanges"
     "TestModifiesBaselineFromVersionChange"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # unidiff 1.0.1 stopped starting a new file at a "---" header inside an
+    # open "diff --git" block (matiasb/python-unidiff#144), so the parser is
+    # still on setup.py when this fixture's last block targets
+    # .secrets.baseline, and parsing the fixture raises UnidiffParseError.
     "test_filename_filters_are_invoked_first"
     "test_success"
   ];
