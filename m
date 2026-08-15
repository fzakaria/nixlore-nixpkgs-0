From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nvchecker: 2.21 -> 2.22
Date: Sat, 15 Aug 2026 13:16:31 +0000
Message-ID: <552976.patch.97c9f3cf1adb@nixpkgs.nixlore.dev>
In-Reply-To: <552976@nixpkgs.nixlore.dev>
References: <552976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552976/commits/97c9f3cf1adb9242f9aa8316b9920c8e2b553841
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/development/python-modules/nvchecker/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nvchecker/default.nix b/pkgs/development/python-modules/nvchecker/default.nix
index 1317b88aa8c0..5fc9e3275336 100644
--- a/pkgs/development/python-modules/nvchecker/default.nix
+++ b/pkgs/development/python-modules/nvchecker/default.nix
@@ -18,6 +18,7 @@
   pytest-asyncio,
   pytestCheckHook,
   pytest-httpbin,
+  pytest-rerunfailures,
   pythonOlder,
   setuptools,
   structlog,
@@ -27,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nvchecker";
-  version = "2.21";
+  version = "2.22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lilydjwg";
     repo = "nvchecker";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XQrroiuDM9ISmfQLUbYIAzBOSYtO6q1MXqMfC3X8BUI=";
+    hash = "sha256-QNcL1zlcFkQgJwrBnk9ubDPUyNYvAsaZ0kZHl71AqEU=";
   };
 
   __darwinAllowLocalNetworking = true;
@@ -56,6 +57,7 @@ buildPythonPackage (finalAttrs: {
   optional-dependencies = {
     # vercmp = [ pyalpm ];
     awesomeversion = [ awesomeversion ];
+    # portage = [ portage ];
     pypi = [ packaging ];
     htmlparser = [ lxml ];
     rpmrepo = [ lxml ] ++ lib.optionals (pythonOlder "3.14") [ zstandard ];
@@ -72,6 +74,7 @@ buildPythonPackage (finalAttrs: {
     flaky
     pytest-asyncio
     pytest-httpbin
+    pytest-rerunfailures
     pytestCheckHook
   ]
   ++ builtins.concatLists (builtins.attrValues finalAttrs.passthru.optional-dependencies);
