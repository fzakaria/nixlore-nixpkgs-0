From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.gipc: mark broken
Date: Mon, 11 May 2026 19:59:30 +0000
Message-ID: <519139.patch.162dfff8b832@nixpkgs.nixlore.dev>
In-Reply-To: <519139@nixpkgs.nixlore.dev>
References: <519139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519139/commits/162dfff8b832e45086a63e099cfdd8e73bc44eb4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hangs during tests in library code, not test code.
---
 pkgs/development/python-modules/gipc/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/gipc/default.nix b/pkgs/development/python-modules/gipc/default.nix
index ffa2cecf3973..12ed22ce78a5 100644
--- a/pkgs/development/python-modules/gipc/default.nix
+++ b/pkgs/development/python-modules/gipc/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   gevent,
   pytestCheckHook,
+  pythonAtLeast,
   setuptools,
 }:
 
@@ -46,6 +47,8 @@ buildPythonPackage rec {
   ];
 
   meta = {
+    # https://github.com/jgehrcke/gipc/issues/141
+    broken = pythonAtLeast "3.14";
     description = "Gevent-cooperative child processes and IPC";
     longDescription = ''
       Usage of Python's multiprocessing package in a gevent-powered
