From: "Jonathan Roemer" <jroemer@cytracom.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Address PR feedback
Date: Wed, 22 Oct 2025 19:25:19 +0000
Message-ID: <454651.patch.be62bd3c4efc@nixpkgs.nixlore.dev>
In-Reply-To: <454651@nixpkgs.nixlore.dev>
References: <454651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454651/commits/be62bd3c4efc38d7a53f6ac85febf9bf33730b8e
X-GitHub-Login: pid1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/descope/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/descope/default.nix b/pkgs/development/python-modules/descope/default.nix
index 80c13250abd2..b8decd256ef0 100644
--- a/pkgs/development/python-modules/descope/default.nix
+++ b/pkgs/development/python-modules/descope/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "1.7.11";
   pyproject = true;
 
-  disabled = pythonOlder "3.8.1";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-x4JsBweG7d6htBqDUfAMfgatOD+a03F5Pxa9y/BEFjA=";
@@ -41,14 +39,14 @@ buildPythonPackage rec {
   # Package does not include tests in distribution
   doCheck = false;
 
-  # Skip runtime dependency check - liccheck is a dev dependency
-  dontCheckRuntimeDeps = true;
+  # Remove liccheck dev dependency from runtime dependencies
+  pythonRemoveDeps = [ "liccheck" ];
 
-  meta = with lib; {
+  meta = ; {
     description = "Descope Python SDK";
     homepage = "https://descope.com/";
     changelog = "https://github.com/descope/python-sdk/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ pid1 ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pid1 ];
   };
 }
