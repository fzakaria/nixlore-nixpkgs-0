From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.litestar: ignore warning in pytest for python>=3.14
Date: Sun, 01 Feb 2026 10:33:35 +0000
Message-ID: <485890.patch.218e6aa90b55@nixpkgs.nixlore.dev>
In-Reply-To: <485890@nixpkgs.nixlore.dev>
References: <485890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485890/commits/218e6aa90b55a7445e35c427acbeee686f365f76
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking: https://github.com/NixOS/nixpkgs/issues/475732
---
 pkgs/development/python-modules/litestar/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/litestar/default.nix b/pkgs/development/python-modules/litestar/default.nix
index 1f38166a6972..2b1da81ceb9a 100644
--- a/pkgs/development/python-modules/litestar/default.nix
+++ b/pkgs/development/python-modules/litestar/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
   hatchling,
@@ -150,6 +151,11 @@ buildPythonPackage (finalAttrs: {
     "docs/examples/"
   ];
 
+  pytestFlags = lib.optionals (pythonAtLeast "3.14") [
+    # UserWarning: Core Pydantic V1 functionality isn't compatible with Python 3.14 or greater.
+    "-Wignore::UserWarning"
+  ];
+
   disabledTests = [
     # StartupError
     "test_subprocess_async_client"
