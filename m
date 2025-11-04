From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] shadow: Disable failing unit test
Date: Tue, 04 Nov 2025 00:01:28 +0000
Message-ID: <458284.patch.8b161e7479c9@nixpkgs.nixlore.dev>
In-Reply-To: <458284@nixpkgs.nixlore.dev>
References: <458284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458284/commits/8b161e7479c9c3d2cd1a445160aae765f7d8998a
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadow/disable-xaprintf-test.patch | 14 ++++++++++++++
 pkgs/by-name/sh/shadow/package.nix                 |  3 +++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/sh/shadow/disable-xaprintf-test.patch

diff --git a/pkgs/by-name/sh/shadow/disable-xaprintf-test.patch b/pkgs/by-name/sh/shadow/disable-xaprintf-test.patch
new file mode 100644
index 000000000000..bdf45af1d604
--- /dev/null
+++ b/pkgs/by-name/sh/shadow/disable-xaprintf-test.patch
@@ -0,0 +1,14 @@
+diff --git a/tests/unit/Makefile.am b/tests/unit/Makefile.am
+index 6e94318..dca18bb 100644
+--- a/tests/unit/Makefile.am
++++ b/tests/unit/Makefile.am
+@@ -10,8 +10,7 @@ check_PROGRAMS = \
+     test_snprintf \
+     test_strncpy \
+     test_strtcpy \
+-    test_typetraits \
+-    test_xaprintf
++    test_typetraits
+ 
+ if ENABLE_LOGIND
+ check_PROGRAMS += \
diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
index 96acc8a0efe3..16d8a74adb7e 100644
--- a/pkgs/by-name/sh/shadow/package.nix
+++ b/pkgs/by-name/sh/shadow/package.nix
@@ -77,6 +77,9 @@ stdenv.mkDerivation rec {
     # Would have to be done as part of the NixOS modules,
     # see https://github.com/NixOS/nixpkgs/issues/109457
     ./fix-install-with-tcb.patch
+    # This unit test fails: https://github.com/shadow-maint/shadow/issues/1382
+    # Can be removed after the next release
+    ./disable-xaprintf-test.patch
   ];
 
   postPatch = ''
