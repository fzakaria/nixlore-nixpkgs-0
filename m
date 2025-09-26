From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bpftrace: backport RLIMIT_NOFILE fix
Date: Fri, 26 Sep 2025 14:56:42 +0000
Message-ID: <446368.patch.3e518e5d58cc@nixpkgs.nixlore.dev>
In-Reply-To: <446368@nixpkgs.nixlore.dev>
References: <446368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446368/commits/3e518e5d58cc35697d994554e453aefc67c3bddb
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bpftrace 0.24 requires more fd than previously for syscalls,
as we found out the hard way with test breaking.
Upstream rolled in an improvement setting ulimit automatically
and removing the need to adjust the test, so backport the fix
and remove the test kludge
---
 nixos/tests/bpf.nix                  |  7 +------
 pkgs/by-name/bp/bpftrace/package.nix | 10 ++++++++++
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/bpf.nix b/nixos/tests/bpf.nix
index eb71e716119f..b1b5624831c1 100644
--- a/nixos/tests/bpf.nix
+++ b/nixos/tests/bpf.nix
@@ -21,12 +21,7 @@
     # simple BEGIN probe (user probe on bpftrace itself)
     print(machine.succeed("bpftrace -e 'BEGIN { print(\"ok\\n\"); exit(); }'"))
     # tracepoint
-    # workaround: this needs more than the default of 1k FD to attach ~350 probes, bump fd limit
-    # see https://github.com/bpftrace/bpftrace/issues/2110
-    print(machine.succeed("""
-        ulimit -n 2048
-        bpftrace -e 'tracepoint:syscalls:sys_enter_* { print(probe); exit() }'
-    """))
+    print(machine.succeed("bpftrace -e 'tracepoint:syscalls:sys_enter_* { print(probe); exit() }'"))
     # kprobe
     print(machine.succeed("bpftrace -e 'kprobe:schedule { print(probe); exit() }'"))
     # BTF
diff --git a/pkgs/by-name/bp/bpftrace/package.nix b/pkgs/by-name/bp/bpftrace/package.nix
index 8ca62fb0ea9f..d45836aa7151 100644
--- a/pkgs/by-name/bp/bpftrace/package.nix
+++ b/pkgs/by-name/bp/bpftrace/package.nix
@@ -39,6 +39,16 @@ stdenv.mkDerivation rec {
       includes = [ "src/ast/passes/clang_parser.cpp" ];
       hash = "sha256-xk+/eBNJJJSUqNTs0HFr0BAaqRB5B7CNWRSmnoBMTs0=";
     })
+    (fetchpatch {
+      name = "increase-RLIMIT_NOFILE-if-needed.patch";
+      url = "https://github.com/bpftrace/bpftrace/pull/4716.patch";
+      includes = [
+        "src/bpftrace.cpp"
+        "src/main.cpp"
+        "src/required_resources.h"
+      ];
+      hash = "sha256-kRFyfuLf2CUR5QNJljLFNwmAzAoa8I3DNIW4SWwSUd0=";
+    })
   ];
 
   buildInputs = with llvmPackages; [
