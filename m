From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] python313Packages.pproxy: fix optional dependencies
Date: Sun, 02 Nov 2025 20:06:49 +0000
Message-ID: <457894.patch.8ea6d8cbff2c@nixpkgs.nixlore.dev>
In-Reply-To: <457894@nixpkgs.nixlore.dev>
References: <457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457894/commits/8ea6d8cbff2ce4224549de77a75e79220fcf0c62
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more correct and the uvloop glue is broken with latest uvloop,
which makes psycopg tests and probably more things to fail randomly.
---
 .../development/python-modules/pproxy/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pproxy/default.nix b/pkgs/development/python-modules/pproxy/default.nix
index 8d355218a0cc..e3d26f1b90d7 100644
--- a/pkgs/development/python-modules/pproxy/default.nix
+++ b/pkgs/development/python-modules/pproxy/default.nix
@@ -4,6 +4,9 @@
   fetchFromGitHub,
   pycryptodome,
   uvloop,
+  asyncssh,
+  aioquic,
+  python-daemon,
   setuptools,
   pythonOlder,
 }:
@@ -24,10 +27,14 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ setuptools ];
 
-  propagatedBuildInputs = [
-    pycryptodome
-    uvloop
-  ];
+  optional-dependencies = {
+    accelerated = [ pycryptodome uvloop ];
+    sshtunnel = [ asyncssh ];
+    quic = [ aioquic ];
+    daemon = [ python-daemon ];
+  };
+
+  nativeCheckInputs = lib.flatten (lib.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "pproxy" ];
 
