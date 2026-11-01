From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-recording: fix test failure
Date: Sun, 01 Nov 2026 22:53:09 +0000
Message-ID: <581988.patch.01662759c314@nixpkgs.nixlore.dev>
In-Reply-To: <581988@nixpkgs.nixlore.dev>
References: <581988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581988/commits/01662759c314689fc6d5084a16128812bb1928ab
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-recording/default.nix      | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-recording/default.nix b/pkgs/development/python-modules/pytest-recording/default.nix
index 4632f7de9365..06e0d5956ab2 100644
--- a/pkgs/development/python-modules/pytest-recording/default.nix
+++ b/pkgs/development/python-modules/pytest-recording/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   # install dependencies
   pytest,
   vcrpy,
@@ -26,6 +27,17 @@ buildPythonPackage rec {
     hash = "sha256-S++MnI0GgpQxS6kFkt05kcE4JMW7jyFjJ3o7DhfYoVA=";
   };
 
+  patches = [
+    # fixes test_pytest_vcr_incompatibility test
+    (fetchpatch {
+      url = "https://github.com/kiwicom/pytest-recording/pull/211.patch";
+      excludes = [
+        ".github/workflows/build.yml"
+      ];
+      hash = "sha256-rQnS4Z26jdQ5qKpMmsF/TU/jpdgxu7eCqgDB7GOmLpE=";
+    })
+  ];
+
   build-system = [ hatchling ];
 
   buildInputs = [
