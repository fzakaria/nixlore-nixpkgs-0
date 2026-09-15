From: "Mohamed Hamza" <mhamza@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysql84: fix mysqld_safe on darwin
Date: Tue, 15 Sep 2026 15:42:44 +0000
Message-ID: <563611.patch.abf5f21216fa@nixpkgs.nixlore.dev>
In-Reply-To: <563611@nixpkgs.nixlore.dev>
References: <563611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563611/commits/abf5f21216fa80d45d4eb02966f74eeb43de57ac
X-GitHub-Login: mhamza15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`scripts/CMakeLists.txt` probes `ps` at configure time to set `FIND_PROC`
for `mysqld_safe`. In the darwin sandbox `ps` cannot see other processes,
so the probe fails and cmake emits an `if` with no condition.

This sets `FIND_PROC` directly when building for `APPLE`, so the probe is
skipped.

Fixes #383903

Assisted-by: Claude Fable 5.1
---
 .../mysql84/mysqld-safe-find-proc-darwin.patch | 18 ++++++++++++++++++
 pkgs/by-name/my/mysql84/package.nix            |  3 ++-
 2 files changed, 20 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/my/mysql84/mysqld-safe-find-proc-darwin.patch

diff --git a/pkgs/by-name/my/mysql84/mysqld-safe-find-proc-darwin.patch b/pkgs/by-name/my/mysql84/mysqld-safe-find-proc-darwin.patch
new file mode 100644
index 000000000000..24c953391cc7
--- /dev/null
+++ b/pkgs/by-name/my/mysql84/mysqld-safe-find-proc-darwin.patch
@@ -0,0 +1,18 @@
+scripts/CMakeLists.txt probes `ps` at configure time to set FIND_PROC for
+mysqld_safe. In the nix darwin sandbox `ps` cannot see other processes, so
+the probe fails and cmake emits an `if` with no condition. Set FIND_PROC
+directly for APPLE so the probe is skipped.
+
+--- a/scripts/CMakeLists.txt
++++ b/scripts/CMakeLists.txt
+@@ -293,6 +293,10 @@
+     SET (FIND_PROC
+       "ps wwwp $PID | grep -v mysqld_safe | grep -- $MYSQLD > /dev/null")
+   ENDIF()
++  IF(APPLE)
++    SET (FIND_PROC
++      "ps -p $PID | grep -v mysqld_safe | grep -- $MYSQLD > /dev/null")
++  ENDIF()
+   IF(SOLARIS)
+     SET (FIND_PROC
+       "ps -p $PID | grep -v mysqld_safe | grep -- $MYSQLD > /dev/null")
diff --git a/pkgs/by-name/my/mysql84/package.nix b/pkgs/by-name/my/mysql84/package.nix
index 9403fcd2ace9..d23d4ad896fc 100644
--- a/pkgs/by-name/my/mysql84/package.nix
+++ b/pkgs/by-name/my/mysql84/package.nix
@@ -38,7 +38,8 @@ let
 
     patches = [
       ./no-force-outline-atomics.patch # Do not force compilers to turn on -moutline-atomics switch
-    ];
+    ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin ./mysqld-safe-find-proc-darwin.patch;
 
     ## NOTE: MySQL upstream frequently twiddles the invocations of libtool. When updating, you might proactively grep for libtool references.
     postPatch = ''
