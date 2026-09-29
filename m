From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] stirling-pdf: make async timeout test deterministic
Date: Tue, 29 Sep 2026 02:56:20 +0000
Message-ID: <568090.patch.f5fc8f7ebc80@nixpkgs.nixlore.dev>
In-Reply-To: <568090@nixpkgs.nixlore.dev>
References: <568090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568090/commits/f5fc8f7ebc80132031b6d1e6a0a942fe4ca40842
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hold the test work until the timeout callback is observed. A 200 ms busy wait can finish before the callback on loaded builders.

Assisted-by: Codex (GPT-6)
---
 .../fix-flaky-job-timeout-test.patch          | 42 +++++++++++++++++++
 pkgs/by-name/st/stirling-pdf/package.nix      |  3 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/st/stirling-pdf/fix-flaky-job-timeout-test.patch

diff --git a/pkgs/by-name/st/stirling-pdf/fix-flaky-job-timeout-test.patch b/pkgs/by-name/st/stirling-pdf/fix-flaky-job-timeout-test.patch
new file mode 100644
index 000000000000..d2c8a150c259
--- /dev/null
+++ b/pkgs/by-name/st/stirling-pdf/fix-flaky-job-timeout-test.patch
@@ -0,0 +1,42 @@
+diff --git a/app/common/src/test/java/stirling/software/common/service/JobExecutorServiceMoreTest.java b/app/common/src/test/java/stirling/software/common/service/JobExecutorServiceMoreTest.java
+--- a/app/common/src/test/java/stirling/software/common/service/JobExecutorServiceMoreTest.java
++++ b/app/common/src/test/java/stirling/software/common/service/JobExecutorServiceMoreTest.java
+@@ -15,5 +15,6 @@ import java.util.Map;
+ import java.util.Optional;
+ import java.util.concurrent.CompletableFuture;
++import java.util.concurrent.CountDownLatch;
+ import java.util.function.Supplier;
+ 
+ import org.junit.jupiter.api.BeforeEach;
+@@ -202,17 +203,24 @@ class JobExecutorServiceMoreTest {
+         @Test
+         @DisplayName("a job that exceeds its timeout is recorded as timed out")
+         void asyncTimeoutRecorded() {
++            CountDownLatch finishWork = new CountDownLatch(1);
+             Supplier<Object> work =
+                     () -> {
+-                        long start = System.nanoTime();
+-                        while (System.nanoTime() - start < 200_000_000L) {
+-                            // busy wait beyond the 1ms timeout
++                        try {
++                            // Keep the work pending until the timeout has been observed.
++                            finishWork.await();
++                        } catch (InterruptedException e) {
++                            Thread.currentThread().interrupt();
+                         }
+                         return "late";
+                     };
+-            // 1ms custom timeout, async, non-queueable.
+-            ResponseEntity<?> response = service.runJobGeneric(true, work, 1L, false, 10);
+-            assertThat(response.getBody()).isInstanceOf(JobResponse.class);
+-            verify(taskManager, timeout(5000)).setError(anyString(), eq("Job timed out"));
++            try {
++                // 1ms custom timeout, async, non-queueable.
++                ResponseEntity<?> response = service.runJobGeneric(true, work, 1L, false, 10);
++                assertThat(response.getBody()).isInstanceOf(JobResponse.class);
++                verify(taskManager, timeout(5000)).setError(anyString(), eq("Job timed out"));
++            } finally {
++                finishWork.countDown();
++            }
+         }
+     }
diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
index 325ef5144a9e..a057c9a5b4f2 100644
--- a/pkgs/by-name/st/stirling-pdf/package.nix
+++ b/pkgs/by-name/st/stirling-pdf/package.nix
@@ -99,6 +99,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     # tests require network facilities intentionally unavailable in the Nix sandbox
     ./skip-sandbox-incompatible-tests.patch
+
+    # A busy wait can finish before the timeout callback runs on loaded builders.
+    ./fix-flaky-job-timeout-test.patch
   ]
   ++ lib.optionals (withAdditionalFeatures || isDesktopVariant) [
     ./skip-proprietary-network-test.patch
