From: "Moritz Angermann" <moritz@zw3rk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: preserve audit-tmpdir classifier failures
Date: Mon, 19 Oct 2026 06:32:54 +0000
Message-ID: <575856.patch.bed6939a16c4@nixpkgs.nixlore.dev>
In-Reply-To: <575856@nixpkgs.nixlore.dev>
References: <575856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575856/commits/bed6939a16c497e68079bb5bd67e712919394412
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait for the classifier and both FIFO handlers, propagate pipeline errors,
and clean up scratch paths after all children finish. Use the C locale
inside the classifier for bytewise file signatures and avoid restoring
the default macOS locale in its forked Bash process.

Add a portable regression for direct and conditional callers, find failure,
child cleanup, caller locale preservation, and wrapper classification.

Assisted-by: OpenAI Codex (GPT-6; GPT-6 Luna)
---
 .../build-support/setup-hooks/audit-tmpdir.sh |  57 ++++++-
 pkgs/test/stdenv/audit-tmpdir.nix             |  21 +++
 pkgs/test/stdenv/audit-tmpdir.sh              | 147 ++++++++++++++++++
 pkgs/test/stdenv/hooks.nix                    |   4 +-
 4 files changed, 220 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/test/stdenv/audit-tmpdir.nix
 create mode 100644 pkgs/test/stdenv/audit-tmpdir.sh

diff --git a/pkgs/build-support/setup-hooks/audit-tmpdir.sh b/pkgs/build-support/setup-hooks/audit-tmpdir.sh
index 25fe203f813b..e165e72dfbe6 100644
--- a/pkgs/build-support/setup-hooks/audit-tmpdir.sh
+++ b/pkgs/build-support/setup-hooks/audit-tmpdir.sh
@@ -23,20 +23,30 @@ auditTmpdir() {
 
     # Classifier: identify ELF and script files
     (
-        find "$dir" -type f -not -path '*/.build-id/*' -print0 \
-        | while IFS= read -r -d $'\0' file; do
+        # Read file signatures bytewise, including when helpers restore LANG.
+        # On Darwin, restoring the default locale can query macOS preferences after fork.
+        export LC_ALL=C
+        set -o pipefail
+        if find "$dir" -type f -not -path '*/.build-id/*' -print0 |
+        while IFS= read -r -d $'\0' file; do
             if isELF "$file"; then
-                printf '%s\0' "$file" >&3
+                printf '%s\0' "$file" >&3 || exit $?
             elif isScript "$file"; then
                 filename=${file##*/}
                 dir=${file%/*}
                 if [ -e "$dir/.$filename-wrapped" ]; then
-                    printf '%s\0' "$file" >&4
+                    printf '%s\0' "$file" >&4 || exit $?
                 fi
             fi
-        done
+        done; then
+            pipeline_status=0
+        else
+            pipeline_status=$?
+        fi
         exec 3>&- 4>&-
+        exit "$pipeline_status"
     ) 3> "$elf_fifo" 4> "$script_fifo" &
+    local pid_classifier=$!
 
     # Handler: check RPATHs concurrently
     (
@@ -61,8 +71,39 @@ auditTmpdir() {
     ) &
     local pid_script=$!
 
-    wait "$pid_elf" || { echo "Some binaries contain forbidden references to $TMPDIR/. Check the error above!"; exit 1; }
-    wait "$pid_script" || { echo "Some scripts contain forbidden references to $TMPDIR/. Check the error above!"; exit 1; }
+    local classifier_status=0 elf_status=0 script_status=0 cleanup_status=0
+    if wait "$pid_classifier"; then
+        classifier_status=0
+    else
+        classifier_status=$?
+        echo "auditTmpdir: classifier/find pipeline failed with status $classifier_status" >&2
+    fi
+    if wait "$pid_elf"; then
+        elf_status=0
+    else
+        elf_status=$?
+        echo "auditTmpdir: ELF handler failed with status $elf_status" >&2
+    fi
+    if wait "$pid_script"; then
+        script_status=0
+    else
+        script_status=$?
+        echo "auditTmpdir: script handler failed with status $script_status" >&2
+    fi
+    if rm -r "$tmpdir"; then
+        cleanup_status=0
+    else
+        cleanup_status=$?
+        echo "auditTmpdir: could not remove temporary directory (status $cleanup_status)" >&2
+    fi
 
-    rm -r "$tmpdir"
+    if (( classifier_status != 0 )); then
+        return "$classifier_status"
+    elif (( elf_status != 0 )); then
+        return "$elf_status"
+    elif (( script_status != 0 )); then
+        return "$script_status"
+    else
+        return "$cleanup_status"
+    fi
 }
diff --git a/pkgs/test/stdenv/audit-tmpdir.nix b/pkgs/test/stdenv/audit-tmpdir.nix
new file mode 100644
index 000000000000..99829d0050b9
--- /dev/null
+++ b/pkgs/test/stdenv/audit-tmpdir.nix
@@ -0,0 +1,21 @@
+{
+  initialBash,
+  initialPath,
+  stdenv,
+}:
+
+(derivation {
+  name = "test-audit-tmpdir";
+  system = stdenv.system;
+  builder = "${initialBash}/bin/bash";
+  inherit initialPath;
+  args = [
+    "${./audit-tmpdir.sh}"
+    "${../../stdenv/generic/setup.sh}"
+    "${../../build-support/setup-hooks/audit-tmpdir.sh}"
+    "${initialBash}/bin/bash"
+  ];
+})
+// {
+  meta = { };
+}
diff --git a/pkgs/test/stdenv/audit-tmpdir.sh b/pkgs/test/stdenv/audit-tmpdir.sh
new file mode 100644
index 000000000000..ffad811276b1
--- /dev/null
+++ b/pkgs/test/stdenv/audit-tmpdir.sh
@@ -0,0 +1,147 @@
+#!/usr/bin/env bash
+set -euo pipefail
+
+if [[ ${1-} == child ]]; then
+  shift
+  mode=$1 setup=$2 hook=$3 root=$4
+  fixture=$5 temp=$6 state=$7 call_log=$8 expected_status=$9
+  . "$setup"
+  . "$hook"
+  export TMPDIR="$temp" NIX_BUILD_CORES=1
+
+  finish_child() {
+    local status=$?
+    printf 'child_exit=%s remaining_jobs=%s caller_locale=%s\n' "$status" "$(jobs -pr)" "${LC_ALL-}" > "$state" || status=$?
+    (exit "$status")
+    exitHandler
+  }
+  trap finish_child EXIT
+
+  if [[ $mode == classifier ]]; then
+    audit_test_parent=$BASHPID
+    printf '%s\n' "$audit_test_parent" > "$call_log.parent"
+    isELF() {
+      [[ $BASHPID == "$audit_test_parent" ]] && return 1
+      printf '%s\n' "$LC_ALL" > "$call_log.locale"
+      printf '%s\n' "$BASHPID" >> "$call_log"
+      exit 73
+    }
+  elif [[ $mode == find ]]; then
+    find() { return 41; }
+  fi
+
+  case $mode in
+    classifier)
+      export LC_ALL=POSIX
+      if [[ $expected_status == direct ]]; then
+        set -e
+        auditTmpdir "$fixture"
+      else
+        if auditTmpdir "$fixture"; then status=0; else status=$?; fi
+        printf 'returned=%s\n' "$status"
+        exit "$status"
+      fi
+      ;;
+    find)
+      if auditTmpdir "$fixture"; then status=0; else status=$?; fi
+      printf 'returned=%s\n' "$status"
+      exit "$status"
+      ;;
+    safe-wrapper)
+      auditTmpdir "$fixture"
+      [[ -z $(jobs -pr) ]]
+      ;;
+    unsafe-wrapper)
+      if auditTmpdir "$fixture"; then status=0; else status=$?; fi
+      printf 'returned=%s\n' "$status"
+      exit "$status"
+      ;;
+    *)
+      echo "unknown child mode: $mode" >&2
+      exit 2
+      ;;
+  esac
+  exit 0
+fi
+
+setup=$1
+hook=$2
+bash_bin=$3
+. "$setup"
+root="$NIX_BUILD_TOP/audit-tmpdir-test.$$"
+logs="$root/logs"
+temp="$root/tmp"
+ordinary="$root/ordinary"
+unsafe="$root/unsafe"
+mkdir -m 700 -p "$logs" "$temp" "$ordinary" "$unsafe"
+
+fail() { echo "FAIL: $*" >&2; exit 1; }
+check_no_jobs_and_fifo_cleanup() {
+  local state=$1 label=$2 exit_file=$3 child_status
+  child_status=$(cat "$exit_file")
+  grep -Eq "^child_exit=$child_status remaining_jobs= caller_locale=" "$state" || fail "$label left child jobs running"
+  [[ -z $(find "$temp" -mindepth 1 -maxdepth 1 -print) ]] || fail "$label left FIFO scratch behind"
+}
+run_child() {
+  local mode=$1 caller=$2 fixture=$3 expected=$4 stem=$5
+  local status
+  set +e
+  "$bash_bin" "$0" child "$mode" "$setup" "$hook" "$root" "$fixture" "$temp" "$logs/$stem.state" "$logs/$stem.calls" "$caller" > "$logs/$stem.log" 2>&1
+  status=$?
+  set -e
+  if [[ $expected == nonzero ]]; then
+    [[ $status -ne 0 && $status -ne 124 && $status -ne 137 ]] || fail "$stem returned $status, expected a non-timeout failure"
+  else
+    [[ $status -eq $expected ]] || fail "$stem returned $status, expected $expected"
+  fi
+  printf '%s\n' "$status" > "$logs/$stem.exit"
+}
+
+printf 'plain fixture\n' > "$ordinary/plain"
+
+# Both caller contexts must receive the fatal classifier subprocess status.
+for caller in direct conditional; do
+  stem="classifier-$caller"
+  run_child classifier "$caller" "$ordinary" 73 "$stem"
+  grep -Fq 'classifier/find pipeline failed with status 73' "$logs/$stem.log" || fail "$stem diagnostic missing"
+  check_no_jobs_and_fifo_cleanup "$logs/$stem.state" "$stem" "$logs/$stem.exit"
+  grep -Fxq 'C' "$logs/$stem.calls.locale" || fail "$stem classifier did not observe LC_ALL=C"
+  grep -Fxq "child_exit=73 remaining_jobs= caller_locale=POSIX" "$logs/$stem.state" || fail "$stem changed its caller locale"
+  [[ $(wc -l < "$logs/$stem.calls") -eq 1 ]] || fail "$stem did not invoke the classifier exactly once"
+  classifier_pid=$(cat "$logs/$stem.calls")
+  [[ $classifier_pid != "$(cat "$logs/$stem.calls.parent")" ]] || fail "$stem override ran in the caller"
+  if kill -0 "$classifier_pid" 2>/dev/null; then fail "$stem classifier process remains alive"; fi
+  if [[ $caller == conditional ]]; then grep -Fxq 'returned=73' "$logs/$stem.log" || fail "$stem conditional status mismatch"; fi
+done
+
+# A failing find must survive both pipefail and the final FIFO descriptor close.
+run_child find conditional "$ordinary" 41 find-failure
+grep -Fq 'classifier/find pipeline failed with status 41' "$logs/find-failure.log" || fail "find failure diagnostic missing"
+grep -Fxq 'returned=41' "$logs/find-failure.log" || fail "find failure status mismatch"
+check_no_jobs_and_fifo_cleanup "$logs/find-failure.state" find-failure "$logs/find-failure.exit"
+
+# Existing wrapper behavior remains: safe scripts pass and TMPDIR references fail.
+printf '#!/bin/sh\nexit 0\n' > "$ordinary/tool"
+: > "$ordinary/.tool-wrapped"
+chmod +x "$ordinary/tool"
+unicode_tool="$ordinary/tool-é"
+printf '#!/bin/sh\nexit 0\n' > "$unicode_tool"
+: > "$ordinary/.tool-é-wrapped"
+chmod +x "$unicode_tool"
+run_child safe-wrapper unused "$ordinary" 0 safe-wrapper
+check_no_jobs_and_fifo_cleanup "$logs/safe-wrapper.state" safe-wrapper "$logs/safe-wrapper.exit"
+
+unicode_unsafe_tool="$unsafe/tool-é"
+printf '#!/bin/sh\nexec cat %s/temporary-file\n' "$temp" > "$unicode_unsafe_tool"
+: > "$unsafe/.tool-é-wrapped"
+chmod +x "$unicode_unsafe_tool"
+run_child unsafe-wrapper unused "$unsafe" nonzero unsafe-wrapper
+grep -Fq 'contains a forbidden reference to ' "$logs/unsafe-wrapper.log" || fail "unsafe wrapper rejection diagnostic missing"
+check_no_jobs_and_fifo_cleanup "$logs/unsafe-wrapper.state" unsafe-wrapper "$logs/unsafe-wrapper.exit"
+
+rm -rf "$root"
+mkdir -p "$out"
+
+echo 'PASS: fatal classifier exit propagated to direct and conditional callers; classifier and FIFO handlers reaped'
+echo 'PASS: find failure propagated through the final FIFO close'
+echo 'PASS: safe wrapper accepted and TMPDIR-bearing wrapper rejected'
diff --git a/pkgs/test/stdenv/hooks.nix b/pkgs/test/stdenv/hooks.nix
index 38e17095f8fa..978b126a242c 100644
--- a/pkgs/test/stdenv/hooks.nix
+++ b/pkgs/test/stdenv/hooks.nix
@@ -12,7 +12,9 @@
   no-broken-symlinks = lib.recurseIntoAttrs (
     import ./no-broken-symlinks.nix { inherit stdenv lib pkgs; }
   );
-  # TODO: add audit-tmpdir
+  audit-tmpdir = import ./audit-tmpdir.nix {
+    inherit initialBash initialPath stdenv;
+  };
   compress-man-pages =
     let
       manFile = pkgs.writeText "small-man" ''
