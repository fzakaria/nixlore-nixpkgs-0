From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.appthreat-vulnerability-db: refactor
Date: Tue, 12 Aug 2025 23:06:09 +0000
Message-ID: <433229.patch.f0d77de7800b@nixpkgs.nixlore.dev>
In-Reply-To: <433229@nixpkgs.nixlore.dev>
References: <433229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433229/commits/f0d77de7800b853b58900be5345a0abed41547d0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/appthreat-vulnerability-db/default.nix   | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
index d2a54be37417..616f7d29b567 100644
--- a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
+++ b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
@@ -16,6 +16,7 @@
   semver,
   setuptools,
   tabulate,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -53,8 +54,9 @@ buildPythonPackage rec {
   ++ httpx.optional-dependencies.http2;
 
   nativeCheckInputs = [
-    pytestCheckHook
     pytest-cov-stub
+    pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
   preCheck = ''
@@ -74,7 +76,7 @@ buildPythonPackage rec {
     description = "Vulnerability database and package search for sources such as OSV, NVD, GitHub and npm";
     homepage = "https://github.com/appthreat/vulnerability-db";
     changelog = "https://github.com/AppThreat/vulnerability-db/releases/tag/${src.tag}";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
     mainProgram = "vdb";
   };
