From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sentry-sdk: 2.54.0 -> 2.58.0
Date: Wed, 15 Apr 2026 23:11:00 +0000
Message-ID: <510437.patch.6d7c32939046@nixpkgs.nixlore.dev>
In-Reply-To: <510437@nixpkgs.nixlore.dev>
References: <510437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510437/commits/6d7c32939046005ddedfdf1cc7eb1471a1fa4dcf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/getsentry/sentry-python/blob/2.58.0/CHANGELOG.md
---
 pkgs/development/python-modules/sentry-sdk/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
index 6e5d7602a967..39fae848a2eb 100644
--- a/pkgs/development/python-modules/sentry-sdk/default.nix
+++ b/pkgs/development/python-modules/sentry-sdk/default.nix
@@ -62,19 +62,20 @@
   pytest-xdist,
   pytest-watch,
   responses,
+  socksio,
   stdenv,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "sentry-sdk";
-  version = "2.54.0";
+  version = "2.58.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "getsentry";
     repo = "sentry-python";
     tag = finalAttrs.version;
-    hash = "sha256-+NMOfOhzj7QAkwspI28wGNs6ATDzH6HWT479+7l9DBo=";
+    hash = "sha256-SdGzHeniLwP8i7iIax5FtCd/qNDLLtg9luWbwpKIoz8=";
   };
 
   postPatch = ''
@@ -95,6 +96,7 @@ buildPythonPackage (finalAttrs: {
     anthropic = [ anthropic ];
     # TODO: arq
     asyncpg = [ asyncpg ];
+    asyncio = [ httpcore ] ++ httpcore.optional-dependencies.asyncio;
     beam = [ apache-beam ];
     bottle = [ bottle ];
     celery = [ celery ];
@@ -164,7 +166,9 @@ buildPythonPackage (finalAttrs: {
     pytest-xdist
     pytest-watch
     pytestCheckHook
+    socksio
   ]
+  ++ finalAttrs.finalPackage.optional-dependencies.asyncio
   ++ finalAttrs.finalPackage.optional-dependencies.http2;
 
   __darwinAllowLocalNetworking = true;
