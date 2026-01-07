From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python314Packages.pyserial-asyncio-fast: disable
Date: Wed, 07 Jan 2026 11:50:33 +0000
Message-ID: <477715.patch.4b52c7d176e8@nixpkgs.nixlore.dev>
In-Reply-To: <477715@nixpkgs.nixlore.dev>
References: <477715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477715/commits/4b52c7d176e8d883df2b28034b237668181cda76
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests fail with

    RuntimeError: There is no current event loop in thread 'MainThread'.
---
 .../python-modules/pyserial-asyncio-fast/default.nix          | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pyserial-asyncio-fast/default.nix b/pkgs/development/python-modules/pyserial-asyncio-fast/default.nix
index 99940e26d627..f8a1c4c8c780 100644
--- a/pkgs/development/python-modules/pyserial-asyncio-fast/default.nix
+++ b/pkgs/development/python-modules/pyserial-asyncio-fast/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
   setuptools,
@@ -19,6 +20,9 @@ buildPythonPackage rec {
   version = "0.16";
   pyproject = true;
 
+  # https://github.com/home-assistant-libs/pyserial-asyncio-fast/pull/37
+  disabled = pythonAtLeast "3.14";
+
   src = fetchFromGitHub {
     owner = "bdraco";
     repo = "pyserial-asyncio-fast";
