From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tsduck: fall back to SCHED_OTHER
Date: Thu, 23 Oct 2025 09:12:59 +0000
Message-ID: <454832.patch.e9ec3092c1cb@nixpkgs.nixlore.dev>
In-Reply-To: <454832@nixpkgs.nixlore.dev>
References: <454832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454832/commits/e9ec3092c1cb51ecc8472ac7d5d0b1bb14bb34ee
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg builders can run under Linux scheduler policies that
pthread_attr_setschedpolicy rejects.

Retry with SCHED_OTHER so TSDuck does not fail all
thread-dependent tests before they start.

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 pkgs/by-name/ts/tsduck/package.nix            |  2 ++
 .../ts/tsduck/sched-policy-fallback.patch     | 25 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ts/tsduck/sched-policy-fallback.patch

diff --git a/pkgs/by-name/ts/tsduck/package.nix b/pkgs/by-name/ts/tsduck/package.nix
index 7ccef9d4ec66..54698c79b9bc 100644
--- a/pkgs/by-name/ts/tsduck/package.nix
+++ b/pkgs/by-name/ts/tsduck/package.nix
@@ -78,6 +78,8 @@ stdenv.mkDerivation (finalAttrs: {
     # no $HOME). Only the TSUNIT_DEFINE_TEST stanzas are removed; the
     # matching TSUNIT_DECLARE_TEST lines remain as harmless declarations.
     ./tests-sandbox.patch
+    # fall back when Linux builders use scheduler policies rejected by pthreads
+    ./sched-policy-fallback.patch
   ];
   checkTarget = "test";
   doCheck = true;
diff --git a/pkgs/by-name/ts/tsduck/sched-policy-fallback.patch b/pkgs/by-name/ts/tsduck/sched-policy-fallback.patch
new file mode 100644
index 000000000000..d69fe993dbd4
--- /dev/null
+++ b/pkgs/by-name/ts/tsduck/sched-policy-fallback.patch
@@ -0,0 +1,25 @@
+Fall back to SCHED_OTHER when pthread_attr_setschedpolicy() rejects
+the current scheduler policy.
+
+Linux sched_getscheduler() can return SCHED_IDLE or SCHED_BATCH, but
+pthread_attr_setschedpolicy() only accepts SCHED_OTHER, SCHED_FIFO,
+or SCHED_RR. Builders that run under the extra Linux policies otherwise
+make every TSDuck thread creation fail.
+
+--- a/src/libtscore/system/tsThread.cpp
++++ b/src/libtscore/system/tsThread.cpp
+@@ -222,8 +222,12 @@ bool ts::Thread::start()
+ 
+     // Set scheduling policy identical as current process.
+     if (::pthread_attr_setschedpolicy(&attr, ThreadAttributes::PthreadSchedulingPolicy()) != 0) {
+-        ::pthread_attr_destroy(&attr);
+-        return false;
++        // Linux sched_getscheduler() may return SCHED_IDLE or SCHED_BATCH
++        // which pthread_attr_setschedpolicy() rejects; fall back to SCHED_OTHER.
++        if (::pthread_attr_setschedpolicy(&attr, SCHED_OTHER) != 0) {
++            ::pthread_attr_destroy(&attr);
++            return false;
++        }
+     }
+ 
+     // Set scheduling priority.
