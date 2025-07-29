From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.trakit: 0.2.2 -> 0.2.5
Date: Tue, 29 Jul 2025 07:05:54 +0000
Message-ID: <429285.patch.346afb36b0cd@nixpkgs.nixlore.dev>
In-Reply-To: <429285@nixpkgs.nixlore.dev>
References: <429285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429285/commits/346afb36b0cdf89156c91b275325efcc7f4ba66c
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trakit/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/trakit/default.nix b/pkgs/development/python-modules/trakit/default.nix
index 5fbe67a6cf17..d5db7f459427 100644
--- a/pkgs/development/python-modules/trakit/default.nix
+++ b/pkgs/development/python-modules/trakit/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
-  nix-update-script,
 
   # build dependencies
   poetry-core,
@@ -20,16 +19,16 @@
 
 buildPythonPackage rec {
   pname = "trakit";
-  version = "0.2.2";
+  version = "0.2.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "ratoaq2";
     repo = "trakit";
-    rev = version;
-    hash = "sha256-VV+pdsQ5WEALYZgu4AmvNce1rCTLSYPZtTMjh+aExsU=";
+    tag = version;
+    hash = "sha256-x/83yRzvQ81+wS0lJr52KYBMoPvSVDr17ppxG/lSfUg=";
   };
 
   build-system = [ poetry-core ];
@@ -52,12 +51,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "trakit" ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Guess additional information from track titles";
     homepage = "https://github.com/ratoaq2/trakit";
-    changelog = "https://github.com/ratoaq2/trakit/releases/tag/${version}";
+    changelog = "https://github.com/ratoaq2/trakit/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ eljamm ];
   };
