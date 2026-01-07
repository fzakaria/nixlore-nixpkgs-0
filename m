From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.trio-asyncio: disable
Date: Wed, 07 Jan 2026 11:26:50 +0000
Message-ID: <477709.patch.dbbbfa54655b@nixpkgs.nixlore.dev>
In-Reply-To: <477709@nixpkgs.nixlore.dev>
References: <477709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477709/commits/dbbbfa54655b61031f9f28224f1fea1a4728171d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to be imported with

    AttributeError: module 'asyncio.events' has no attribute 'BaseDefaultEventLoopPolicy'
---
 pkgs/development/python-modules/trio-asyncio/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/trio-asyncio/default.nix b/pkgs/development/python-modules/trio-asyncio/default.nix
index cef3210be1eb..e29d707ab897 100644
--- a/pkgs/development/python-modules/trio-asyncio/default.nix
+++ b/pkgs/development/python-modules/trio-asyncio/default.nix
@@ -10,6 +10,7 @@
   exceptiongroup,
   pytest-trio,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
 }:
 
@@ -18,7 +19,8 @@ buildPythonPackage rec {
   version = "0.15.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  # https://github.com/python-trio/trio-asyncio/issues/160
+  disabled = pythonAtLeast "3.14";
 
   src = fetchFromGitHub {
     owner = "python-trio";
