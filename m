From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] valkey: fix build by skipping benchmarks
Date: Sat, 07 Nov 2026 14:47:52 +0000
Message-ID: <584522.patch.71df039f0b9f@nixpkgs.nixlore.dev>
In-Reply-To: <584522@nixpkgs.nixlore.dev>
References: <584522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584522/commits/71df039f0b9f0374355e7c0b03367ce63effd0e6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Benchmarks produce an error messge in the sandbox ("monotonic: x86
linux, kernel clocksource is unknown, not using TSC") which is
misinterpreted as test failure. Since benchmarks are irrelevant in our
builds disabling them is the straightforward fix.

Not-cherry-picked-because: Unstable separated the tests (but they still fail)
---
 pkgs/by-name/va/valkey/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
index df76483e81b7..c2a722da19ea 100644
--- a/pkgs/by-name/va/valkey/package.nix
+++ b/pkgs/by-name/va/valkey/package.nix
@@ -94,6 +94,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Skip some more flaky tests.
     # Skip test requiring custom jemalloc (unit/memefficiency, unit/type/string).
+    # Skip integration/valkey-benchmark: since 9.1.3, valkey warns on stderr when
+    # it can't read /sys/.../current_clocksource (no /sys in the sandbox), and
+    # these tests treat any stderr output as a failure.
     ./runtest \
       --no-latency \
       --timeout 2000 \
@@ -102,7 +105,8 @@ stdenv.mkDerivation (finalAttrs: {
       --skipunit unit/memefficiency \
       --skipunit unit/type/string \
       --skipunit integration/failover \
-      --skipunit integration/aof-multi-part
+      --skipunit integration/aof-multi-part \
+      --skipunit integration/valkey-benchmark
 
     runHook postCheck
   '';
