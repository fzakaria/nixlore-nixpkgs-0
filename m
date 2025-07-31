From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ansible: add extraPackages option
Date: Thu, 31 Jul 2025 09:53:23 +0000
Message-ID: <429802.patch.c451cbe29796@nixpkgs.nixlore.dev>
In-Reply-To: <429802@nixpkgs.nixlore.dev>
References: <429802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429802/commits/c451cbe29796db1fc762e4e0ae6269cf3b0ce4d9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ac983b702d1b0e3c732dd57e43d192355fa122cb)
---
 pkgs/development/python-modules/ansible/core.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index ab334d4a10a5..419353af3064 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  python,
   pythonOlder,
   installShellFiles,
   docutils,
@@ -25,6 +26,8 @@
   windowsSupport ? false,
   pywinrm,
   xmltodict,
+  # Additional packages to add to dependencies
+  extraPackages ? _: [ ],
 }:
 
 buildPythonPackage rec {
@@ -88,7 +91,8 @@ buildPythonPackage rec {
     scp
     xmltodict
   ]
-  ++ lib.optionals windowsSupport [ pywinrm ];
+  ++ lib.optionals windowsSupport [ pywinrm ]
+  ++ extraPackages python.pkgs;
 
   pythonRelaxDeps = [ "resolvelib" ];
 
