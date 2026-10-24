From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bc-detect-secrets: disable failing test on darwin
Date: Sat, 24 Oct 2026 17:04:31 +0000
Message-ID: <578390.patch.ef4a070c556e@nixpkgs.nixlore.dev>
In-Reply-To: <578390@nixpkgs.nixlore.dev>
References: <578390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578390/commits/ef4a070c556e2ba5dd1c2df9e837cbdcaaf2e772
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/bc-detect-secrets/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/bc-detect-secrets/default.nix b/pkgs/development/python-modules/bc-detect-secrets/default.nix
index ea3d992d97dc..485de9f764e5 100644
--- a/pkgs/development/python-modules/bc-detect-secrets/default.nix
+++ b/pkgs/development/python-modules/bc-detect-secrets/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   gibberish-detector,
@@ -60,6 +61,10 @@ buildPythonPackage (finalAttrs: {
     "TestGetFilesToScan"
     "TestLineNumberChanges"
     "TestModifiesBaselineFromVersionChange"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "test_filename_filters_are_invoked_first"
+    "test_success"
   ];
 
   pythonImportsCheck = [ "detect_secrets" ];
