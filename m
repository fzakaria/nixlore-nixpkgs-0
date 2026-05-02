From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knockpy: 7.0.2 -> 9.0.0
Date: Sat, 02 May 2026 06:09:24 +0000
Message-ID: <515757.patch.8bd884f8d8c0@nixpkgs.nixlore.dev>
In-Reply-To: <515757@nixpkgs.nixlore.dev>
References: <515757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515757/commits/8bd884f8d8c09fe32482481706490a0a6bcd85fa
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knockpy/package.nix | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/kn/knockpy/package.nix b/pkgs/by-name/kn/knockpy/package.nix
index a73ae217c24e..749cfa835ce7 100644
--- a/pkgs/by-name/kn/knockpy/package.nix
+++ b/pkgs/by-name/kn/knockpy/package.nix
@@ -6,22 +6,22 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "knockpy";
-  version = "7.0.2";
+  version = "9.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "guelfoweb";
-    repo = "knock";
+    repo = "knockpy";
     tag = finalAttrs.version;
-    hash = "sha256-tJNosM8zGzH0uMvVawoBl2d+8xkVzTIjycnHHjnMzSo=";
+    hash = "sha256-azgciGYf6Km6MuBE7RRHhcx1hhc309FTv3KOfZ25Iqo=";
   };
 
   pythonRelaxDeps = [
-    "beautifulsoup4"
     "dnspython"
+    "httpx"
     "pyopenssl"
-    "requests"
-    "tqdm"
+    "python-dotenv"
+    "rich"
   ];
 
   build-system = with python3.pkgs; [
@@ -29,22 +29,23 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   dependencies = with python3.pkgs; [
-    beautifulsoup4
     dnspython
+    httpx
+    h2
     pyopenssl
-    requests
-    tqdm
+    python-dotenv
+    rich
   ];
 
   # Project has no tests
   doCheck = false;
 
-  pythonImportsCheck = [ "knock" ];
+  pythonImportsCheck = [ "knockpy" ];
 
   meta = {
     description = "Tool to scan subdomains";
-    homepage = "https://github.com/guelfoweb/knock";
-    changelog = "https://github.com/guelfoweb/knock/releases/tag/${finalAttrs.version}";
+    homepage = "https://github.com/guelfoweb/knockpy";
+    changelog = "https://github.com/guelfoweb/knockpy/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "knockpy";
