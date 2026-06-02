From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.graphite-web: fix for concurrent Darwin builds
Date: Tue, 02 Jun 2026 23:51:18 +0000
Message-ID: <527340.patch.59a8fc346afd@nixpkgs.nixlore.dev>
In-Reply-To: <527340@nixpkgs.nixlore.dev>
References: <527340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527340/commits/59a8fc346afd547319b2f8ef1847edad8f4c9026
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:opus-4.8
---
 pkgs/development/python-modules/graphite-web/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/graphite-web/default.nix b/pkgs/development/python-modules/graphite-web/default.nix
index 654b3fe7126e..7a78a8f271a4 100644
--- a/pkgs/development/python-modules/graphite-web/default.nix
+++ b/pkgs/development/python-modules/graphite-web/default.nix
@@ -100,9 +100,12 @@ buildPythonPackage {
   ];
 
   preCheck =
-    # Start a redis server
+    # Start a redis server on a per-build port. Darwin builds share the host
+    # network (no netns isolation), so concurrent builds would otherwise
+    # collide on the default port 6379. test_redis_tagdb reads TEST_REDIS_PORT.
     ''
-      ${pkgs.valkey}/bin/redis-server &
+      export TEST_REDIS_PORT=$(( ($$ % 20000) + 20000 ))
+      ${pkgs.valkey}/bin/redis-server --port "$TEST_REDIS_PORT" &
       REDIS_PID=$!
     '';
 
