From: "Ihar Hrachyshka" <ihrachyshka@nvidia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ovn: fetch patches instead of inlining
Date: Tue, 16 Sep 2025 22:42:38 +0000
Message-ID: <443589.patch.761cbe0fd569@nixpkgs.nixlore.dev>
In-Reply-To: <443589@nixpkgs.nixlore.dev>
References: <443589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443589/commits/761cbe0fd56970e39a728270f8b0e1fb7f1bf23a
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are merged upstream now.
---
 ...pect-musl-error-string-for-EIO-errno.patch | 31 ----------------
 ...alhost-when-setting-wrong-ovn-remote.patch | 37 -------------------
 pkgs/by-name/ov/ovn/package.nix               | 13 +++++--
 3 files changed, 9 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/by-name/ov/ovn/0001-tests-Expect-musl-error-string-for-EIO-errno.patch
 delete mode 100644 pkgs/by-name/ov/ovn/0002-tests-Use-localhost-when-setting-wrong-ovn-remote.patch

diff --git a/pkgs/by-name/ov/ovn/0001-tests-Expect-musl-error-string-for-EIO-errno.patch b/pkgs/by-name/ov/ovn/0001-tests-Expect-musl-error-string-for-EIO-errno.patch
deleted file mode 100644
index 174421236802..000000000000
--- a/pkgs/by-name/ov/ovn/0001-tests-Expect-musl-error-string-for-EIO-errno.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From d4ead86b2184d1fc2748ed2b6fae8c0dceaf76c8 Mon Sep 17 00:00:00 2001
-From: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
-Date: Thu, 11 Sep 2025 23:37:28 -0400
-Subject: [PATCH ovn 1/2] tests: Expect musl error string for EIO errno.
-
-Musl uses a slightly different string representation for the error,
-which makes the test fail on cleanup because an unexpected warning is
-observed in the service log.
-
-This patch will ignore both glibc and musl error messages.
-
-Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
----
- tests/ovn-controller.at | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/tests/ovn-controller.at b/tests/ovn-controller.at
-index 0b00906ae..bec06e527 100644
---- a/tests/ovn-controller.at
-+++ b/tests/ovn-controller.at
-@@ -846,6 +846,7 @@ OVN_CLEANUP([hv1
- /Certificate must be configured to use SSL/d
- /SSL_read: error/d
- /receive error: Input/d
-+/receive error: I\/O error/d
- /connection dropped/d
- ])
- AT_CLEANUP
--- 
-2.50.1
-
diff --git a/pkgs/by-name/ov/ovn/0002-tests-Use-localhost-when-setting-wrong-ovn-remote.patch b/pkgs/by-name/ov/ovn/0002-tests-Use-localhost-when-setting-wrong-ovn-remote.patch
deleted file mode 100644
index 11efc948e361..000000000000
--- a/pkgs/by-name/ov/ovn/0002-tests-Use-localhost-when-setting-wrong-ovn-remote.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-From 44d9d58461e15314edf507d0379bff991d7e9964 Mon Sep 17 00:00:00 2001
-From: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
-Date: Thu, 11 Sep 2025 23:40:51 -0400
-Subject: [PATCH ovn 2/2] tests: Use localhost when setting "wrong" ovn-remote.
-
-In some isolated environments (e.g. in nixpkgs build sandbox), the
-network namespace doesn't have any routes or interfaces but `lo`. In
-this case, an attempt to connect to 192.168.0.10 results in ENETUNREACH,
-producing an unexpected "Network unreachable" warning message in service
-log file - breaking the test cleanup checks.
-
-Since the test case doesn't seem to care if the address is available, as
-long as there is no SB database actually running at the configured
-ovn-remote port, use the localhost address instead (which is always
-present, even in the most isolated environments).
-
-Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
----
- tests/ovn-controller.at | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/tests/ovn-controller.at b/tests/ovn-controller.at
-index bec06e527..a8a9a2da2 100644
---- a/tests/ovn-controller.at
-+++ b/tests/ovn-controller.at
-@@ -404,7 +404,7 @@ check_sbdb_connection () {
- 
- OVS_WAIT_UNTIL([check_sbdb_connection connected])
- 
--ovs-vsctl set open . external_ids:ovn-remote=tcp:192.168.0.10:6642
-+ovs-vsctl set open . external_ids:ovn-remote=tcp:127.0.0.1:12345
- OVS_WAIT_UNTIL([check_sbdb_connection 'not connected'])
- 
- # reset the remote for clean-up
--- 
-2.50.1
-
diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
index 286a3d54caf5..6b31afc65586 100644
--- a/pkgs/by-name/ov/ovn/package.nix
+++ b/pkgs/by-name/ov/ovn/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   autoreconfHook,
   libbpf,
   libcap_ng,
@@ -31,11 +32,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     # Fix test failure with musl libc.
-    # https://patchwork.ozlabs.org/project/ovn/patch/20250912035054.50593-1-ihar.hrachyshka@gmail.com/
-    ./0001-tests-Expect-musl-error-string-for-EIO-errno.patch
+    (fetchpatch {
+      url = "https://github.com/ovn-org/ovn/commit/d0b187905c45ce039163d18cc82869918946a41c.patch";
+      hash = "sha256-mTpNpH1ZSSMLtpZmy6jKjGDu84jL0ECr+HVh1PQzaVA=";
+    })
     # Fix sandbox test failure.
-    # https://patchwork.ozlabs.org/project/ovn/patch/20250912035054.50593-2-ihar.hrachyshka@gmail.com/
-    ./0002-tests-Use-localhost-when-setting-wrong-ovn-remote.patch
+    (fetchpatch {
+      url = "https://github.com/ovn-org/ovn/commit/b396babaa54ea0c8d943bbfef751dbdbf288c7af.patch";
+      hash = "sha256-RjWxT3EYKjGhtvCq3bAhKN9PrPTkSR72xPkQQ4SPWWU=";
+    })
   ];
 
   nativeBuildInputs = [
