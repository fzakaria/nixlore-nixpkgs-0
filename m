From: "Konstantin Bogdanov" <konstantin@clickhouse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.clickhouse-cityhash: fix build for Python 3.13
Date: Sun, 07 Sep 2025 11:52:41 +0000
Message-ID: <440905.patch.e71a1ad8da7d@nixpkgs.nixlore.dev>
In-Reply-To: <440905@nixpkgs.nixlore.dev>
References: <440905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440905/commits/e71a1ad8da7d780ae6c99dc73b632a20ee433014
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clickhouse-cityhash/default.nix     | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/clickhouse-cityhash/default.nix b/pkgs/development/python-modules/clickhouse-cityhash/default.nix
index 87094e3f5244..1ef113b016a6 100644
--- a/pkgs/development/python-modules/clickhouse-cityhash/default.nix
+++ b/pkgs/development/python-modules/clickhouse-cityhash/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   cython,
   fetchPypi,
+  fetchpatch,
   pythonOlder,
   setuptools,
 }:
@@ -24,6 +25,15 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  patches = [
+    (fetchpatch {
+      # Cython 3.1 removed long() function.
+      # https://github.com/xzkostyan/clickhouse-cityhash/pull/6
+      url = "https://github.com/thevar1able/clickhouse-cityhash/commit/1109fc80e24cb44ec9ee2885e1e5cce7141c7ad8.patch";
+      hash = "sha256-DcmASvDK160IokC5OuZoXpAHKbBOReGs96SU7yW9Ncc=";
+    })
+  ];
+
   doCheck = false;
 
   pythonImportsCheck = [ "clickhouse_cityhash" ];
