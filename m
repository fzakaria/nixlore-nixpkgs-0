From: "Andrei Lapshin" <alapshin@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] beanprice: 2.0.0 -> 2.1.0
Date: Tue, 30 Sep 2025 21:30:34 +0000
Message-ID: <447586.patch.18d33c67a32e@nixpkgs.nixlore.dev>
In-Reply-To: <447586@nixpkgs.nixlore.dev>
References: <447586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447586/commits/18d33c67a32eb7df53afac061786945b8365e612
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beanprice/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/beanprice/package.nix b/pkgs/by-name/be/beanprice/package.nix
index 58e2fa5a0ec7..e5bd5fba72aa 100644
--- a/pkgs/by-name/be/beanprice/package.nix
+++ b/pkgs/by-name/be/beanprice/package.nix
@@ -6,20 +6,22 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "beanprice";
-  version = "2.0.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "beancount";
     repo = "beanprice";
     tag = "v${version}";
-    hash = "sha256-+bqYnTzZByJlCPUhThM2B9UjgdWzjF21Yiw3fQAZ6k4=";
+    hash = "sha256-Lhr8CRysZbI6dpPwRSN6DgvnKrxsIzH5YyZXRLU1l3Q=";
   };
 
   build-system = with python3Packages; [ setuptools ];
 
   dependencies = with python3Packages; [
     beancount
+    curl-cffi
+    diskcache
     python-dateutil
     regex
     requests
@@ -31,6 +33,12 @@ python3Packages.buildPythonApplication rec {
     regex
   ];
 
+  # Disable tests that require internet access
+  disabledTestPaths = [
+    "beanprice/price_test.py"
+    "beanprice/sources/yahoo_test.py"
+  ];
+
   pythonImportsCheck = [ "beanprice" ];
 
   meta = {
