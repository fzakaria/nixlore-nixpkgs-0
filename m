From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-discovery: fix vermin test dependency
Date: Sun, 25 Oct 2026 15:05:30 +0000
Message-ID: <578842.patch.d4928584882c@nixpkgs.nixlore.dev>
In-Reply-To: <578842@nixpkgs.nixlore.dev>
References: <578842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578842/commits/d4928584882c860ea153156027d40f42446aad68
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.1-sol)
---
 pkgs/development/python-modules/python-discovery/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-discovery/default.nix b/pkgs/development/python-modules/python-discovery/default.nix
index 9bce847361d6..9836185190c3 100644
--- a/pkgs/development/python-modules/python-discovery/default.nix
+++ b/pkgs/development/python-modules/python-discovery/default.nix
@@ -14,6 +14,8 @@
   # tests
   pytest-mock,
   pytestCheckHook,
+  python,
+  toPythonModule,
   vermin,
 }:
 
@@ -44,7 +46,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     pytest-mock
     pytestCheckHook
-    vermin
+    (toPythonModule (vermin.override { python3Packages = python.pkgs; }))
   ];
 
   meta = {
