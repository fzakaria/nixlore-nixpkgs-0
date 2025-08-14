From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kube-hunter: remove future
Date: Thu, 14 Aug 2025 16:35:19 +0000
Message-ID: <433734.patch.5309e1462984@nixpkgs.nixlore.dev>
In-Reply-To: <433734@nixpkgs.nixlore.dev>
References: <433734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433734/commits/5309e1462984c442aedd86ac9503d2fb9618df14
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kube-hunter/package.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ku/kube-hunter/package.nix b/pkgs/by-name/ku/kube-hunter/package.nix
index 4635d1a51ed9..9669979d65a7 100644
--- a/pkgs/by-name/ku/kube-hunter/package.nix
+++ b/pkgs/by-name/ku/kube-hunter/package.nix
@@ -7,27 +7,26 @@
 python3.pkgs.buildPythonApplication rec {
   pname = "kube-hunter";
   version = "0.6.8";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aquasecurity";
     repo = "kube-hunter";
     tag = "v${version}";
-    sha256 = "sha256-+M8P/VSF9SKPvq+yNPjokyhggY7hzQ9qLLhkiTNbJls=";
+    hash = "sha256-+M8P/VSF9SKPvq+yNPjokyhggY7hzQ9qLLhkiTNbJls=";
   };
 
-  nativeBuildInputs = with python3.pkgs; [
-    setuptools-scm
-  ];
+  pythonRemoveDeps = [ "future" ];
+
+  build-system = with python3.pkgs; [ setuptools-scm ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     netaddr
     netifaces
     requests
     prettytable
     urllib3
     ruamel-yaml
-    future
     packaging
     pluggy
     kubernetes
@@ -45,9 +44,7 @@ python3.pkgs.buildPythonApplication rec {
       --replace "kubernetes==12.0.1" "kubernetes"
   '';
 
-  pythonImportsCheck = [
-    "kube_hunter"
-  ];
+  pythonImportsCheck = [ "kube_hunter" ];
 
   disabledTests = [
     # Test is out-dated
@@ -57,7 +54,8 @@ python3.pkgs.buildPythonApplication rec {
   meta = with lib; {
     description = "Tool to search issues in Kubernetes clusters";
     homepage = "https://github.com/aquasecurity/kube-hunter";
-    license = with licenses; [ asl20 ];
+    changelog = "https://github.com/aquasecurity/kube-hunter/releases/tag/${src.tag}";
+    license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
     mainProgram = "kube-hunter";
   };
