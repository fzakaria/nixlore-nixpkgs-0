From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python3Packages.wfuzz: don't make legacy-cgi optional
Date: Mon, 27 Oct 2025 16:28:47 +0000
Message-ID: <456237.patch.96f19043304b@nixpkgs.nixlore.dev>
In-Reply-To: <456237@nixpkgs.nixlore.dev>
References: <456237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456237/commits/96f19043304b1141a8778e5685918e0a045029c0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's null anyway on Python 3.12 and below.
---
 pkgs/development/python-modules/wfuzz/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/wfuzz/default.nix b/pkgs/development/python-modules/wfuzz/default.nix
index 2277341460be..9d00d2a3a5c0 100644
--- a/pkgs/development/python-modules/wfuzz/default.nix
+++ b/pkgs/development/python-modules/wfuzz/default.nix
@@ -14,7 +14,6 @@
   setuptools,
   six,
   fetchpatch2,
-  pythonAtLeast,
   legacy-cgi,
 }:
 
@@ -51,13 +50,13 @@ buildPythonPackage rec {
   dependencies = [
     chardet
     distutils # src/wfuzz/plugin_api/base.py
+    legacy-cgi
     pycurl
     six
     setuptools
     pyparsing
   ]
-  ++ lib.optionals stdenv.hostPlatform.isWindows [ colorama ]
-  ++ lib.optionals (pythonAtLeast "3.13") [ legacy-cgi ];
+  ++ lib.optionals stdenv.hostPlatform.isWindows [ colorama ];
 
   nativeCheckInputs = [
     netaddr
