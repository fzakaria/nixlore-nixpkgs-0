From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flax: 0.11.1 -> 0.11.2
Date: Thu, 28 Aug 2025 22:56:08 +0000
Message-ID: <438038.c3235177195@nixpkgs.nixlore.dev>
In-Reply-To: <438038@nixpkgs.nixlore.dev>
References: <438038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438038#issuecomment-3235177195
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438038`
Commit: `3c3f25f437109e279b47191da8454942d0f0b2bd`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.torchrl
- python312Packages.torchrl.dist

  :white_check_mark: 38 packages built:

- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flaxlib
- python312Packages.flaxlib.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- python313Packages.flaxlib
- python313Packages.flaxlib.dist

---

Error logs: `x86_64-linux`

python312Packages.torchrl
<pre>12240	0.04	/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12 -u /nix/store/f84zsc3qnqs...
12285	0.04	/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12 -u /nix/store/f84zsc3qnqs...
12239	0.03	/nix/store/f84zsc3qnqscriz65by22lj95s11z0g1-python3.12-ray-2.49.0/lib/python3.12/site-packages/ray/c...
928	0.00	/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12 -s -c from multiprocessin...
Refer to the documentation on how to address the out of memory issue: https://docs.ray.io/en/latest/ray-core/scheduling/ray-oom-prevention.html. Consider provisioning more memory on this node or reducing task parallelism by requesting more CPUs per task. Set max_restarts and max_task_retries to enable retry when the task crashes due to OOM. To adjust the kill threshold, set the environment variable `RAY_memory_usage_threshold` when starting Ray. To disable worker killing, set the environment variable `RAY_memory_monitor_refresh_ms` to zero.
FAILED test/test_rb.py::TestRayRB::test_ray_rb_iter - ray.exceptions.OutOfMemoryError: Task was killed due to the node running low on memory.
Memory on the node (IP: 127.0.0.1, ID: 1d1ea7b29ff291005a82b68af0c6d121c56bce2a792121dd899ea327) where the task (task ID: ffffffffffffffffaf3988e496479410be44f25a01000000, name=ReplayBuffer.__init__, pid=12474, memory used=0.04GB) was running was 59.86GB / 62.69GB (0.954918), which exceeds the memory usage threshold of 0.95. Ray killed this worker (ID: 182f6aa5b78b10d9efb335208a4458ee7857ca7f44153d3a47c31b20) because it was the most recently scheduled task; to see more information about memory usage on this node, use `ray logs raylet.out -ip 127.0.0.1`. To see the logs of the worker, use `ray logs worker-182f6aa5b78b10d9efb335208a4458ee7857ca7f44153d3a47c31b20*out -ip 127.0.0.1. Top 10 memory users:
PID	MEM(GB)	COMMAND
924	0.79	/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12 -m pytest --ignore-glob=t...
12102	0.09	/nix/store/f84zsc3qnqscriz65by22lj95s11z0g1-python3.12-ray-2.49.0/lib/python3.12/site-packages/ray/c...
12174	0.06	/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12 /nix/store/f84zsc3qnqscri...
12283	0.06	/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12 -u /nix/store/f84zsc3qnqs...
12173	0.05	/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12 -u /nix/store/f84zsc3qnqs...
12240	0.04	/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12 -u /nix/store/f84zsc3qnqs...
12285	0.04	/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12 -u /nix/store/f84zsc3qnqs...
12474	0.04	ray::IDLE
12239	0.03	/nix/store/f84zsc3qnqscriz65by22lj95s11z0g1-python3.12-ray-2.49.0/lib/python3.12/site-packages/ray/c...
928	0.00	/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12 -s -c from multiprocessin...
Refer to the documentation on how to address the out of memory issue: https://docs.ray.io/en/latest/ray-core/scheduling/ray-oom-prevention.html. Consider provisioning more memory on this node or reducing task parallelism by requesting more CPUs per task. Set max_restarts and max_task_retries to enable retry when the task crashes due to OOM. To adjust the kill threshold, set the environment variable `RAY_memory_usage_threshold` when starting Ray. To disable worker killing, set the environment variable `RAY_memory_monitor_refresh_ms` to zero.
= 2 failed, 20883 passed, 3004 skipped, 2448 deselected, 82710 warnings in 3219.34s (0:53:39) =</pre>
