From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/55] python3Packages.granian: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:19 +0000
Message-ID: <582104.patch.23f2c5cbd484@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/23f2c5cbd4844e649c3f21d102b31d1da0a5d624
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/granian/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
index 2a1b0745899b..f3bac0f2f1ab 100644
--- a/pkgs/development/python-modules/granian/default.nix
+++ b/pkgs/development/python-modules/granian/default.nix
@@ -63,6 +63,7 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
+    cacert
     versionCheckHook
     pytestCheckHook
     pytest-asyncio
@@ -76,9 +77,6 @@ buildPythonPackage rec {
     rm -rf granian/
   '';
 
-  # needed for checks
-  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-
   __darwinAllowLocalNetworking = true;
 
   enabledTestPaths = [ "tests/" ];
