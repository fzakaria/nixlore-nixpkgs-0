From: "xilec" <xilec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Sat, 30 May 2026 13:42:57 +0000
Message-ID: <507754.c4582992400@nixpkgs.nixlore.dev>
In-Reply-To: <507754@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#issuecomment-4582992400
X-GitHub-Login: xilec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that log nails it.

Your `.drv` is byte-identical to mine — `y7knr9gbg311xly3hd57bifyg0bb4890-handy-0.8.3.drv` — and I built that exact derivation successfully (`06f4wim2…`). Same inputs, different result → a **non-deterministic build**, not a version/toolchain difference.

The ~570 missing symbols are the whole `matmul_id_subgroup` family (from `mul_mm.comp` generation), with no `glslc` error and no OOM-kill in the log. That's the signature of [ggml-org/llama.cpp#20868](https://github.com/ggml-org/llama.cpp/issues/20868): `vulkan-shaders-gen` drops a batch of shaders when `fork()` returns `ENOMEM` (`Failed to fork process` / `Cannot allocate memory`) while spawning `glslc`, and those then show up as exactly these `matmul_id_subgroup_* undefined reference` link errors. In that thread it was an out-of-memory-at-`fork()` issue: one reporter fixed it with [more RAM (4→12 GB)](https://github.com/ggml-org/llama.cpp/issues/20868#issuecomment-4107375424), another hit it [serially with 20 GB free](https://github.com/ggml-org/llama.cpp/issues/20868#issuecomment-4224326806). It's `fork()` overcommit, not the OOM-killer — which is why there's no `Killed` in your log — and not parallelism either: `vulkan-shaders-gen` caps workers at `N = min(16, hardware_concurrency)`, so your 32-thread box and my 24-thread box both run N=16. The `Failed to fork process` lines go to its stderr, which `whisper-rs-sys`'s cmake step swallows, so only the link error reaches `nix log` (that's why it's not in your attachment).

Could you check on the build host:

- `cat /proc/sys/vm/overcommit_memory` and `free -h` — strict overcommit (`2`) or little/no swap makes `fork()` of the large shader-gen process `ENOMEM` even with RAM free.

And to confirm/fix, try a rebuild after either:

- `sudo sysctl vm.overcommit_memory=1` (or add swap), so `fork()` always succeeds; or
- capping the daemon's CPUs to lower the concurrent forks: `sudo systemctl set-property nix-daemon AllowedCPUs=0-7`.

(`--cores N` won't help — `vulkan-shaders-gen` ignores it.) If one of those makes it build, it's the upstream #20868 shader-gen robustness issue rather than anything wrong with this package — though a packaging-side guard might be worth it so high-core/low-swap hosts build reliably.
