From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nodejs_22: 22.23.0 -> 22.24.0"
Date: Thu, 10 Dec 2026 10:12:20 +0000
Message-ID: <600268.patch.5b4362b56e0e@nixpkgs.nixlore.dev>
In-Reply-To: <600268@nixpkgs.nixlore.dev>
References: <600268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600268/commits/5b4362b56e0e2f3eab7309556de294db55b459f2
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f66aa5c09e2618c130a6d83d17933353f928e6f8.

It doesn't build for at least 2 people.

not ok 4528 sequential/test-performance-eventloopdelay
  ---
  duration_ms: 7210.09300
  severity: fail
  exitcode: 1
  stack: |-
    node:internal/assert/utils:77
        throw err;
        ^

    AssertionError [ERR_ASSERTION]: The expression evaluated to a falsy value:

      assert(histogram.min > 0)

        at Timeout.spinAWhile [as _onTimeout] (/build/node-v22.24.0/test/sequential/test-performance-eventloopdelay.js:70:7)
        at listOnTimeout (node:internal/timers:585:17)
        at process.processTimers (node:internal/timers:521:7) {
      generatedMessage: true,
      code: 'ERR_ASSERTION',
      actual: false,
      expected: true,
      operator: '==',
      diff: 'simple'
    }

    Node.js v22.24.0
  ...
---
 pkgs/development/web/nodejs/v22.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
index 49dcac4d1ed7..8ae23611b7d3 100644
--- a/pkgs/development/web/nodejs/v22.nix
+++ b/pkgs/development/web/nodejs/v22.nix
@@ -23,8 +23,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "22.24.0";
-  sha256 = "96126a642227a60dc2c2b30d8ded771141da9e126903618e6ce2a6ac6d452102";
+  version = "22.23.5";
+  sha256 = "6cce7c58bf058700c643944903d60a325e8c9ceede1f5c2c088b435f2ada091a";
   patches =
     (
       if (stdenv.hostPlatform.emulatorAvailable buildPackages) then
