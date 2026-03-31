From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] octodns: 1.15.0 -> 1.21.1
Date: Tue, 31 Mar 2026 02:32:02 +0000
Message-ID: <505165.patch.6ae6da1bdaba@nixpkgs.nixlore.dev>
In-Reply-To: <505165@nixpkgs.nixlore.dev>
References: <505165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505165/commits/6ae6da1bdaba0f8cd3929be85d383e9988f60cc3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/octodns/octodns/compare/v1.15.0...v1.21.1
---
 pkgs/by-name/oc/octodns/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/package.nix b/pkgs/by-name/oc/octodns/package.nix
index 5942ffbf4b27..de37d32adcf9 100644
--- a/pkgs/by-name/oc/octodns/package.nix
+++ b/pkgs/by-name/oc/octodns/package.nix
@@ -19,14 +19,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "octodns";
-  version = "1.15.0";
+  version = "1.21.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "octodns";
     repo = "octodns";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wVUMj47Ex2GrCytV0JhmXUKuIwAw59X7+ce/0LhwmkE=";
+    hash = "sha256-V4C7KlRK+PejwnUyodRKlscfesJj4SCqr6JZyiDZqXU=";
   };
 
   build-system = with python3Packages; [
@@ -44,6 +44,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = with python3Packages; [
     pytestCheckHook
+    jsonschema
   ];
 
   pythonImportsCheck = [ "octodns" ];
