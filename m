From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/66] valkey: set upper limit for parallelism in test-suite
Date: Sun, 14 Sep 2025 09:11:58 +0000
Message-ID: <442861.patch.ae6121c986db@nixpkgs.nixlore.dev>
In-Reply-To: <442861@nixpkgs.nixlore.dev>
References: <442861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442861/commits/ae6121c986db5b8a705805e0a7069b7155498c29
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On machines with many build cores, the tests either fail repeatedly or
don't even manage to start because all ports are blocked. For instance,
on a heavy machine with >350 threads, valkey was busy trying to find
ports for its tests for several hours:

    [...]
    Port 23380 was already busy, trying another port...
    Port 23381 was already busy, trying another port...
    Port 23382 was already busy, trying another port...
    Port 23383 was already busy, trying another port...
    Port 23384 was already busy, trying another port...
    Port 23385 was already busy, trying another port...
    Port 23386 was already busy, trying another port...
    Port 23387 was already busy, trying another port...
    Port 23388 was already busy, trying another port...
    Port 23389 was already busy, trying another port...
    Port 23390 was already busy, trying another port...

It should be noted that the tests seem to repeatedly use the same,
smallish range given it always tried to allocate ports in the range of
233xx.

(cherry picked from commit 8e4b0ab719788bfcbc76f635bb50fa307aa8b7f4)
---
 pkgs/by-name/va/valkey/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
index 93d467eb182e..7563832e5eb9 100644
--- a/pkgs/by-name/va/valkey/package.nix
+++ b/pkgs/by-name/va/valkey/package.nix
@@ -96,11 +96,16 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i '/^proc wait_load_handlers_disconnected/{n ; s/wait_for_condition 50 100/wait_for_condition 50 500/; }' \
       tests/support/util.tcl
 
-    # skip some more flaky tests
+    CLIENTS="$NIX_BUILD_CORES"
+    if (( $CLIENTS > 4)); then
+      CLIENTS=4
+    fi
+
+    # Skip some more flaky tests.
     ./runtest \
       --no-latency \
       --timeout 2000 \
-      --clients $NIX_BUILD_CORES \
+      --clients "$CLIENTS" \
       --tags -leaks \
       --skipunit integration/failover \
       --skipunit integration/aof-multi-part
