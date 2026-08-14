From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/29] python3Packages.aiopvapi: 3.4.0 -> 3.4.1
Date: Fri, 14 Aug 2026 19:53:11 +0000
Message-ID: <552745.patch.605c7ab6065a@nixpkgs.nixlore.dev>
In-Reply-To: <552745@nixpkgs.nixlore.dev>
References: <552745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552745/commits/605c7ab6065a5392787c8053e5b8daef83bb6601
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sander76/aio-powerview-api/compare/v3.4.0...v3.4.1

Changelog: https://github.com/sander76/aio-powerview-api/releases/tag/v3.4.1
---
 pkgs/development/python-modules/aiopvapi/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aiopvapi/default.nix b/pkgs/development/python-modules/aiopvapi/default.nix
index e8bf6f87ad42..be3f6189d4d9 100644
--- a/pkgs/development/python-modules/aiopvapi/default.nix
+++ b/pkgs/development/python-modules/aiopvapi/default.nix
@@ -10,21 +10,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiopvapi";
-  version = "3.4.0";
+  version = "3.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sander76";
     repo = "aio-powerview-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pIi6A0YZnkFFg2juThPIO2IymzWZokTnyZl0QNUKstg=";
+    hash = "sha256-JXQTxHWMg/biWEQssk4KCIcTJ1JOG+UIRBI8xw4WfJ8=";
   };
 
-  postPatch = ''
-    substituteInPlace aiopvapi/__version__.py \
-      --replace-fail "3.3.0" "${finalAttrs.version}"
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [ aiohttp ];
