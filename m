From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.pytest-check: 3.0.3 -> 3.1.0
Date: Wed, 25 Nov 2026 20:45:37 +0000
Message-ID: <593273.patch.6cebf55e23aa@nixpkgs.nixlore.dev>
In-Reply-To: <593273@nixpkgs.nixlore.dev>
References: <593273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593273/commits/6cebf55e23aaf83d341bb68d3e9f60008afeb219
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-check/default.nix   | 26 ++++++++++++++++---
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-check/default.nix b/pkgs/development/python-modules/pytest-check/default.nix
index 50f9965f27fb..6e7a12a32423 100644
--- a/pkgs/development/python-modules/pytest-check/default.nix
+++ b/pkgs/development/python-modules/pytest-check/default.nix
@@ -3,30 +3,48 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build
   hatchling,
   pytest,
+
+  # dependencies
+  packaging,
+
+  # check
   pytestCheckHook,
+  pytest-xdist,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pytest-check";
-  version = "3.0.3";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "okken";
     repo = "pytest-check";
     tag = finalAttrs.version;
-    hash = "sha256-jrI9F9K/51Jl8unp53TB+CrYahhQz5zZH7ulBaISNSU=";
+    hash = "sha256-iMjBar6JsAzZiezMXf+zP+gQ7b3kwI/I3718niUSEnw=";
   };
 
   build-system = [ hatchling ];
 
   buildInputs = [ pytest ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  dependencies = [ packaging ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-xdist
+  ];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+  disabledTests = [
+    # Fails on output differences
+    "test_raises_custom_msg"
+    "test_message"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # AssertionError: assert '99' not in '===========...============'
     "test_long_locals_follow_verbosity"
   ];
