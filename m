From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xgrammar: update dependencies
Date: Sun, 26 Oct 2025 20:38:45 +0000
Message-ID: <455955.c3448909152@nixpkgs.nixlore.dev>
In-Reply-To: <455955@nixpkgs.nixlore.dev>
References: <455955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455955#issuecomment-3448909152
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455955`
Commit: `ceaf71d96530764ca4be909a8a5c0ea78eb72314`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist

  :white_check_mark: 8 packages built:

- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python312Packages.xgrammar
- python312Packages.xgrammar.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- python313Packages.xgrammar
- python313Packages.xgrammar.dist

---

Error logs: `x86_64-linux`

python312Packages.kserve
<pre>713     0.38    [pytest-xdist idle]
704     0.37    [pytest-xdist running] test/test_server.py::TestRayServer::test_health_handler
716     0.37    [pytest-xdist idle]
707     0.37    [pytest-xdist idle]
Refer to the documentation on how to address the out of memory issue: https://docs.ray.io/en/latest/ray-core/scheduling/ray-oom-prevention.html. Consider provisioning more memory on this node or reducing task parallelism by requesting more CPUs per task. Set max_restarts and max_task_retries to enable retry when the task crashes due to OOM. To adjust the kill threshold, set the environment variable `RAY_memory_usage_threshold` when starting Ray. To disable worker killing, set the environment variable `RAY_memory_monitor_refresh_ms` to zero.
ERROR test/test_server.py::TestRayServer::test_list_handler - ray.exceptions.OutOfMemoryError: Task was killed due to the node running low on memory.
Memory on the node (IP: 127.0.0.1, ID: 48f1c48b6ee350d28b8533da613dfe7acf6b95510f76cb241babca8b) where the lease (actor ID: NIL_IDlease ID: 0b00000039241a7f77776e42bc36548d65b363563d743292d4cd829554d58cd4, name=SERVE_PROXY_ACTOR-48f1c48b6ee350d28b8533da613dfe7acf6b95510f76cb241babca8b:ProxyActor.__init__, pid=3312, memory used=0.04GB) was running was 14.75GB / 15.51GB (0.951222), which exceeds the memory usage threshold of 0.95. Ray killed this worker (ID: 8c283271c70969f6f8ed7784afd01cd3dc5dcf05d6ef2701101aa32a) because it was the most recently scheduled task; to see more information about memory usage on this node, use `ray logs raylet.out -ip 127.0.0.1`. To see the logs of the worker, use `ray logs worker-8c283271c70969f6f8ed7784afd01cd3dc5dcf05d6ef2701101aa32a*out -ip 127.0.0.1. Top 10 memory users:
PID     MEM(GB) COMMAND
725     0.42    [pytest-xdist idle]
710     0.40    [pytest-xdist running] test/test_server.py::TestMutiProcessServer::test_rest_server_multiprocess
719     0.40    [pytest-xdist running] test/test_server.py::TestRayServer::test_liveness_handler
1685    0.39    /nix/store/qlz1jypzdb320jp0ci0igxg2ghf0974d-python3-3.12.11/bin/python3.12 -s -c from multiprocessin...
1291    0.39    /nix/store/qlz1jypzdb320jp0ci0igxg2ghf0974d-python3-3.12.11/bin/python3.12 -s -c from multiprocessin...
722     0.39    [pytest-xdist running] test/test_dataplane.py::TestDataPlane::test_server_readiness[TEST_RAY_SERVE_M...
713     0.38    [pytest-xdist idle]
704     0.37    [pytest-xdist running] test/test_server.py::TestRayServer::test_health_handler
716     0.37    [pytest-xdist idle]
707     0.37    [pytest-xdist idle]
Refer to the documentation on how to address the out of memory issue: https://docs.ray.io/en/latest/ray-core/scheduling/ray-oom-prevention.html. Consider provisioning more memory on this node or reducing task parallelism by requesting more CPUs per task. Set max_restarts and max_task_retries to enable retry when the task crashes due to OOM. To adjust the kill threshold, set the environment variable `RAY_memory_usage_threshold` when starting Ray. To disable worker killing, set the environment variable `RAY_memory_monitor_refresh_ms` to zero.
============ 260 passed, 18 warnings, 4 errors in 313.93s (0:05:13) ============</pre>

python313Packages.kserve
<pre>710     0.35    [pytest-xdist idle]
713     0.35    [pytest-xdist running] test/test_server.py::TestMutiProcessServer::test_rest_server_multiprocess
707     0.34    [pytest-xdist running] test/test_server.py::TestRayServer::test_health_handler
704     0.32    [pytest-xdist idle]
Refer to the documentation on how to address the out of memory issue: https://docs.ray.io/en/latest/ray-core/scheduling/ray-oom-prevention.html. Consider provisioning more memory on this node or reducing task parallelism by requesting more CPUs per task. Set max_restarts and max_task_retries to enable retry when the task crashes due to OOM. To adjust the kill threshold, set the environment variable `RAY_memory_usage_threshold` when starting Ray. To disable worker killing, set the environment variable `RAY_memory_monitor_refresh_ms` to zero.
ERROR test/test_server.py::TestRayServer::test_health_handler - ray.exceptions.OutOfMemoryError: Task was killed due to the node running low on memory.
Memory on the node (IP: 127.0.0.1, ID: 3db9f058260e3161f549aa0c3f7f82f12cc3562cfc597311be7587db) where the lease (actor ID: NIL_IDlease ID: 08000000123c4dc8afb2497fd1a19f6eb8d896efd71c9ce570db59ea9210f9de, name=SERVE_PROXY_ACTOR-3db9f058260e3161f549aa0c3f7f82f12cc3562cfc597311be7587db:ProxyActor.__init__, pid=3088, memory used=0.04GB) was running was 14.78GB / 15.51GB (0.95328), which exceeds the memory usage threshold of 0.95. Ray killed this worker (ID: 05d15e019fa29bcc0beca01b8d70f0835cabfed8951367b676289829) because it was the most recently scheduled task; to see more information about memory usage on this node, use `ray logs raylet.out -ip 127.0.0.1`. To see the logs of the worker, use `ray logs worker-05d15e019fa29bcc0beca01b8d70f0835cabfed8951367b676289829*out -ip 127.0.0.1. Top 10 memory users:
PID     MEM(GB) COMMAND
725     0.42    [pytest-xdist idle]
802     0.39    /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13 -s -c from multiprocessing...
2053    0.39    /nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13 -s -c from multiprocessing...
722     0.38    [pytest-xdist idle]
716     0.37    [pytest-xdist idle]
719     0.36    [pytest-xdist running] test/test_server.py::TestRayServer::test_liveness_handler
710     0.35    [pytest-xdist idle]
713     0.35    [pytest-xdist running] test/test_server.py::TestMutiProcessServer::test_rest_server_multiprocess
707     0.34    [pytest-xdist running] test/test_server.py::TestRayServer::test_health_handler
704     0.32    [pytest-xdist idle]
Refer to the documentation on how to address the out of memory issue: https://docs.ray.io/en/latest/ray-core/scheduling/ray-oom-prevention.html. Consider provisioning more memory on this node or reducing task parallelism by requesting more CPUs per task. Set max_restarts and max_task_retries to enable retry when the task crashes due to OOM. To adjust the kill threshold, set the environment variable `RAY_memory_usage_threshold` when starting Ray. To disable worker killing, set the environment variable `RAY_memory_monitor_refresh_ms` to zero.
============ 260 passed, 18 warnings, 4 errors in 297.50s (0:04:57) ============</pre>
