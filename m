From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bpftrace: fix nixos test
Date: Mon, 16 Mar 2026 01:45:55 +0000
Message-ID: <500268.patch.724c79f389c7@nixpkgs.nixlore.dev>
In-Reply-To: <500268@nixpkgs.nixlore.dev>
References: <500268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500268/commits/724c79f389c73d8f874d880070e89e3cc3ac9a65
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dominique Martinet <asmadeus@codewreck.org>
---
 nixos/tests/bpf.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/bpf.nix b/nixos/tests/bpf.nix
index 63eaeea906e7..1233870d6336 100644
--- a/nixos/tests/bpf.nix
+++ b/nixos/tests/bpf.nix
@@ -34,12 +34,11 @@
         "    printf(\"tgid: %d\\n\", ((struct task_struct*) curtask)->tgid); exit() "
         "}'"))
     # module BTF (bpftrace >= 0.17)
-    # test is currently disabled on aarch64 as kfunc does not work there yet
-    # https://github.com/iovisor/bpftrace/issues/2496
-    print(machine.succeed("uname -m | grep aarch64 || "
-        "bpftrace -e 'kfunc:nft_trans_alloc_gfp { "
+    print(machine.succeed(
+        "bpftrace -e 'fentry:nft_delchain { "
         "    printf(\"portid: %d\\n\", args->ctx->portid); "
-        "} BEGIN { exit() }'"))
+        "} BEGIN { exit() }'"
+    ))
     # glibc includes
     print(machine.succeed("bpftrace -e '#include <errno.h>\n"
         "BEGIN { printf(\"ok %d\\n\", EINVAL); exit(); }'"))
