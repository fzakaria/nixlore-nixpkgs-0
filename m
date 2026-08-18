From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] kube-hunter: add pkg-resources-backport
Date: Tue, 18 Aug 2026 15:18:11 +0000
Message-ID: <553966.patch.e36498be947c@nixpkgs.nixlore.dev>
In-Reply-To: <553966@nixpkgs.nixlore.dev>
References: <553966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553966/commits/e36498be947cc2299d2e619a69571e471d2d28a7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kube-hunter/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ku/kube-hunter/package.nix b/pkgs/by-name/ku/kube-hunter/package.nix
index 147bea011958..19ca83ab93af 100644
--- a/pkgs/by-name/ku/kube-hunter/package.nix
+++ b/pkgs/by-name/ku/kube-hunter/package.nix
@@ -21,15 +21,16 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   build-system = with python3.pkgs; [ setuptools-scm ];
 
   dependencies = with python3.pkgs; [
+    kubernetes
     netaddr
     netifaces
-    requests
-    prettytable
-    urllib3
-    ruamel-yaml
     packaging
+    pkg-resources-backport
     pluggy
-    kubernetes
+    prettytable
+    requests
+    ruamel-yaml
+    urllib3
   ];
 
   nativeCheckInputs = with python3.pkgs; [
