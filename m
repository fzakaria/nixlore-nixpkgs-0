From: "Andreas Hartmann" <hartan@7x.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] breakpointHook: Fix invalid exit code and write package tests
Date: Sun, 04 Oct 2026 05:00:51 +0000
Message-ID: <570061.patch.a5b1e5ad20a0@nixpkgs.nixlore.dev>
In-Reply-To: <570061@nixpkgs.nixlore.dev>
References: <570061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570061/commits/a5b1e5ad20a0c44ea14c8234a1f2e822b6772a7c
X-GitHub-Login: har7an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to ensure that attachment behavior works as expected now and for future
changes. The invalid exit code did not, strictly speaking, lead to wrong
behavior, as the shell would still terminate with an error. However, the
resulting error message is unexpected from a users point of view and
it's still technically wrong.
---
 pkgs/by-name/br/breakpointHook/attach.sh      |  2 +-
 pkgs/by-name/br/breakpointHook/package.nix    |  5 +++
 .../test-can-attach-valid-id.nix              | 41 +++++++++++++++++++
 .../test-cannot-attach-invalid-id.nix         | 20 +++++++++
 4 files changed, 67 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/br/breakpointHook/test-can-attach-valid-id.nix
 create mode 100644 pkgs/by-name/br/breakpointHook/test-cannot-attach-invalid-id.nix

diff --git a/pkgs/by-name/br/breakpointHook/attach.sh b/pkgs/by-name/br/breakpointHook/attach.sh
index f72e822651fd..e3e160fc5b2b 100755
--- a/pkgs/by-name/br/breakpointHook/attach.sh
+++ b/pkgs/by-name/br/breakpointHook/attach.sh
@@ -49,7 +49,7 @@ id="$1"
 pids="$(pgrep "sleep $id" || :)"
 if [ -z "$pids" ]; then
   echo "Error: No process found for 'sleep $id'. The build must still be running in order to attach. Also make sure it's not on a remote builder." >&2
-  exit 1s
+  exit 1
 elif [ "$(echo "$pids" | wc -l)" -ne 1 ]; then
   echo "Error: Multiple processes found matching 'sleep $id'" >&2
   exit 1
diff --git a/pkgs/by-name/br/breakpointHook/package.nix b/pkgs/by-name/br/breakpointHook/package.nix
index c2a30b5c27f5..6b445bf693ab 100644
--- a/pkgs/by-name/br/breakpointHook/package.nix
+++ b/pkgs/by-name/br/breakpointHook/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildPackages,
+  callPackage,
 
   bashInteractive,
   makeSetupHook,
@@ -33,4 +34,8 @@ makeSetupHook {
     # This shell is also used to load the env variables before the $debugShell is started.
     bashInteractive = lib.getExe bashInteractive;
   };
+  passthru.tests = {
+    can-attach-valid-id = callPackage ./test-can-attach-valid-id.nix { inherit attach; };
+    cannot-attach-invalid-id = callPackage ./test-cannot-attach-invalid-id.nix { inherit attach; };
+  };
 } ./breakpoint-hook.sh
diff --git a/pkgs/by-name/br/breakpointHook/test-can-attach-valid-id.nix b/pkgs/by-name/br/breakpointHook/test-can-attach-valid-id.nix
new file mode 100644
index 000000000000..127dacef5533
--- /dev/null
+++ b/pkgs/by-name/br/breakpointHook/test-can-attach-valid-id.nix
@@ -0,0 +1,41 @@
+{ attach, runCommand }:
+runCommand "can_attach_valid_id" { } ''
+  # The `sleep` provided by coreutils apparently ignores all signals. So
+  # even when it's killed, it will delay execution for the entire defined
+  # interval. Hence, we should keep the interval low here.
+  coproc child { sleep 6; }
+
+  function _exit_5 {
+    exit 5
+  }
+  export debugShell="_exit_5"
+
+  if stderr="$(${attach}/bin/attach 6 2>&1 1>/dev/null)"; then
+    kill -KILL "$child_PID"
+    echo "invalid process attachment succeeded, probably for an unrelated process" 1>&2
+    exit 1
+  else
+    status="$?"
+    kill -KILL "$child_PID"
+    echo "$stderr"
+    case "$status" in
+      5)
+        echo "Test successful" > "$out"
+        exit 0
+        ;;
+      *)
+        if [[ "$stderr" == *"nsenter: reassociate to namespaces failed"* ]]; then
+          # Executing `nsenter` probably requires root privileges
+          # everywhere, so this is expected to fail. But, if it gets to
+          # executing `nsenter` in the first place, the attach was pretty
+          # much successful.
+          echo "Test successful" > "$out"
+          exit 0
+        else
+          echo "Test failed"
+          exit 1
+        fi
+        ;;
+    esac
+  fi
+''
diff --git a/pkgs/by-name/br/breakpointHook/test-cannot-attach-invalid-id.nix b/pkgs/by-name/br/breakpointHook/test-cannot-attach-invalid-id.nix
new file mode 100644
index 000000000000..8329f3671735
--- /dev/null
+++ b/pkgs/by-name/br/breakpointHook/test-cannot-attach-invalid-id.nix
@@ -0,0 +1,20 @@
+{ attach, runCommand }:
+runCommand "cannot_attach_invalid_id" { } ''
+  if stderr="$(${attach}/bin/attach 12345768 2>&1 1>/dev/null)"; then
+    echo "Test failed, attachment mustn't succeed" 1>&2
+    exit 1
+  else
+    status="$?"
+    # The bash 'exit' builtin returns status 2 if the argument is invalid
+    if [[ "$status" -ne 1 ]]; then
+      echo "Test failed, got unexpected exit code '$status'" 1>&2
+      exit 1
+    elif [[ "$stderr" == *"Error: No process found for 'sleep 12345768'."* ]]; then
+      echo "Test successful" > "$out"
+      exit 0
+    else
+      echo "Test failed" 1>&2
+      exit 1
+    fi
+  fi
+''
