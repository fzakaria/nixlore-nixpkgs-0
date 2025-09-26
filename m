From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests/bpf: enable fentry tests for aarch64
Date: Fri, 26 Sep 2025 14:56:41 +0000
Message-ID: <446368.patch.02fc815361bd@nixpkgs.nixlore.dev>
In-Reply-To: <446368@nixpkgs.nixlore.dev>
References: <446368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446368/commits/02fc815361bd99b100c493ed5b3a1931a9bbb788
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have hardware to test but my reading is that fentry should
work for aarch64 starting 6.14

bpftrace also replaced kfunc by fentry to match the kernel feature,
so update the probe name, but it's the same thing
---
 nixos/tests/bpf.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/tests/bpf.nix b/nixos/tests/bpf.nix
index 63eaeea906e7..eb71e716119f 100644
--- a/nixos/tests/bpf.nix
+++ b/nixos/tests/bpf.nix
@@ -34,10 +34,7 @@
         "    printf(\"tgid: %d\\n\", ((struct task_struct*) curtask)->tgid); exit() "
         "}'"))
     # module BTF (bpftrace >= 0.17)
-    # test is currently disabled on aarch64 as kfunc does not work there yet
-    # https://github.com/iovisor/bpftrace/issues/2496
-    print(machine.succeed("uname -m | grep aarch64 || "
-        "bpftrace -e 'kfunc:nft_trans_alloc_gfp { "
+    print(machine.succeed("bpftrace -e 'fentry:nft_trans_alloc_gfp { "
         "    printf(\"portid: %d\\n\", args->ctx->portid); "
         "} BEGIN { exit() }'"))
     # glibc includes
