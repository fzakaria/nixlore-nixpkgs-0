From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/influxdb: add timeouts to ensure quick fail
Date: Sun, 18 Jan 2026 15:45:06 +0000
Message-ID: <481350.patch.027ca6d83bcd@nixpkgs.nixlore.dev>
In-Reply-To: <481350@nixpkgs.nixlore.dev>
References: <481350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481350/commits/027ca6d83bcdb742a4ffba4d6cf30a1a3f812597
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds some timeout values to the test to ensure the test won't need to rely on external timeout values as much.
---
 nixos/tests/influxdb.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/influxdb.nix b/nixos/tests/influxdb.nix
index c66792ab76e4..5da5a8573cc9 100644
--- a/nixos/tests/influxdb.nix
+++ b/nixos/tests/influxdb.nix
@@ -18,20 +18,20 @@
 
     start_all()
 
-    one.wait_for_unit("influxdb.service")
+    one.wait_for_unit("influxdb.service", timeout=30)
 
     # create database
     one.succeed(
-        "curl -XPOST http://localhost:8086/query --data-urlencode 'q=CREATE DATABASE test'"
+        "curl --max-time 15 -XPOST http://localhost:8086/query --data-urlencode 'q=CREATE DATABASE test'"
     )
 
     # write some points and run simple query
     out = one.succeed(
-        "curl -XPOST 'http://localhost:8086/write?db=test' --data-binary 'cpu_load_short,host=server01,region=us-west value=0.64 1434055562000000000'"
+        "curl --max-time 15 -XPOST 'http://localhost:8086/write?db=test' --data-binary 'cpu_load_short,host=server01,region=us-west value=0.64 1434055562000000000'"
     )
 
     qv = "SELECT value FROM cpu_load_short WHERE region='us-west'"
-    cmd = f'curl -GET "http://localhost:8086/query?db=test" --data-urlencode {shlex.quote("q="+ qv)}'
+    cmd = f'curl --max-time 15 -GET "http://localhost:8086/query?db=test" --data-urlencode {shlex.quote("q="+ qv)}'
     out = one.succeed(cmd)
 
     assert "2015-06-11T20:46:02Z" in out
