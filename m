From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.dnspython: 2.9.1 -> 2.9.2
Date: Wed, 25 Nov 2026 06:29:41 +0000
Message-ID: <592855.patch.e8fa5eeca254@nixpkgs.nixlore.dev>
In-Reply-To: <592855@nixpkgs.nixlore.dev>
References: <592855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592855/commits/e8fa5eeca2544277dfc0a92edc90c52c0175ab99
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes CVE-2026-128089
fixes #588144

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
(cherry picked from commit 7f0ce4617646270a5d585a93b351378d4a13c528)
---
 pkgs/development/python-modules/dnspython/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
index bb314651e809..77fac35a27ec 100644
--- a/pkgs/development/python-modules/dnspython/default.nix
+++ b/pkgs/development/python-modules/dnspython/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "dnspython";
-  version = "2.9.1";
+  version = "2.9.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rthalley";
-    repo = pname;
+    repo = "dnspython";
     tag = "v${version}";
-    hash = "sha256-S5hVsKS3k9O9CIznNq6mFrsc94ypKwxHG+9kE+vCl7Y=";
+    hash = "sha256-SepJHOeSPixMeYKonfD3eWzaIvW+YaGgPyavUOWQdUo=";
   };
 
   build-system = [ uv-build ];
@@ -47,6 +47,7 @@ buildPythonPackage rec {
   disabledTests = [
     # dns.exception.SyntaxError: protocol not found
     "test_misc_good_WKS_text"
+    "test_wks_bounds"
   ];
 
   postPatch = ''
