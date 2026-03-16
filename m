From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bpftrace: remove RLIMIT_NOFILE workaround from nixos test
Date: Mon, 16 Mar 2026 01:45:56 +0000
Message-ID: <500268.patch.77d48e8943ad@nixpkgs.nixlore.dev>
In-Reply-To: <500268@nixpkgs.nixlore.dev>
References: <500268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500268/commits/77d48e8943ada5c577b5c79837052547156813a5
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bpftrace 0.24 required more fd than previously for syscalls,
as we found out the hard way with test breaking.
Upstream rolled in an improvement setting ulimit automatically
and removing the need to adjust the test.
---
 nixos/tests/bpf.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/tests/bpf.nix b/nixos/tests/bpf.nix
index 1233870d6336..3419dc2aa715 100644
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
