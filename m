From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cassandra-driver: 3.29.2 -> 3.29.3
Date: Sat, 29 Nov 2025 14:35:56 +0000
Message-ID: <464382.c3591720662@nixpkgs.nixlore.dev>
In-Reply-To: <464382@nixpkgs.nixlore.dev>
References: <464382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464382#issuecomment-3591720662
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove unused args
- group optional deps with deps
- fix tests on darwin

```patch
diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
index 26041083e07a..0f0697fdcb92 100644
--- a/pkgs/development/python-modules/cassandra-driver/default.nix
+++ b/pkgs/development/python-modules/cassandra-driver/default.nix
@@ -6,7 +6,6 @@
   cython,
   eventlet,
   fetchFromGitHub,
-  fetchpatch,
   geomet,
   gevent,
   gremlinpython,
@@ -17,7 +16,6 @@
   pytz,
   pyyaml,
   scales,
-  six,
   sure,
   twisted,
   setuptools,
@@ -50,6 +48,15 @@ buildPythonPackage rec {
     geomet
   ];
 
+  optional-dependencies = {
+    cle = [ cryptography ];
+    eventlet = [ eventlet ];
+    gevent = [ gevent ];
+    graph = [ gremlinpython ];
+    metrics = [ scales ];
+    twisted = [ twisted ];
+  };
+
   nativeCheckInputs = [
     pytestCheckHook
     pytz
@@ -65,6 +72,8 @@ buildPythonPackage rec {
     export CASS_DRIVER_BUILD_CONCURRENCY=$NIX_BUILD_CORES
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   # Make /etc/protocols accessible to allow socket.getprotobyname('tcp') in sandbox,
   # also /etc/resolv.conf is referenced by some tests
   preCheck =
@@ -109,15 +118,6 @@ buildPythonPackage rec {
     "test_nts_token_performance"
   ];
 
-  optional-dependencies = {
-    cle = [ cryptography ];
-    eventlet = [ eventlet ];
-    gevent = [ gevent ];
-    graph = [ gremlinpython ];
-    metrics = [ scales ];
-    twisted = [ twisted ];
-  };
-
   meta = {
     description = "Python client driver for Apache Cassandra";
     homepage = "http://datastax.github.io/python-driver";
```
