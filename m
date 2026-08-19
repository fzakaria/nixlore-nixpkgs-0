From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] kube-hunter: add pkg-resources-backport
Date: Wed, 19 Aug 2026 10:14:51 +0000
Message-ID: <554240.patch.9444506f5f0a@nixpkgs.nixlore.dev>
In-Reply-To: <554240@nixpkgs.nixlore.dev>
References: <554240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554240/commits/9444506f5f0aa787c55d34cbb2cd6036fe61f441
X-GitHub-Login: MaxwellDupre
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
