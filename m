From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.langgraph*: fix bad bulk update, add `skipBulkUpdate=true`
Date: Tue, 26 Aug 2025 17:40:44 +0000
Message-ID: <437178.c3225120662@nixpkgs.nixlore.dev>
In-Reply-To: <437178@nixpkgs.nixlore.dev>
References: <437178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437178#issuecomment-3225120662
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437178`
Commit: `6be0efbc906e6ff97c756ee3eccf974f835a262e`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- python312Packages.langgraph
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python312Packages.langgraph-runtime-inmem
- python312Packages.langgraph-runtime-inmem.dist
- python312Packages.langgraph.dist
- python313Packages.langgraph
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph.dist

  :white_check_mark: 12 packages built:

- python312Packages.langgraph-checkpoint-postgres
- python312Packages.langgraph-checkpoint-postgres.dist
- python312Packages.langgraph-prebuilt
- python312Packages.langgraph-prebuilt.dist
- python312Packages.langgraph-sdk
- python312Packages.langgraph-sdk.dist
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-sdk
- python313Packages.langgraph-sdk.dist

---

Error logs: `x86_64-linux`

python312Packages.langgraph
<pre>CREATE ROLE
CREATE DATABASE
starting redis
waiting for redis to be ready
Could not connect to Valkey at /build/run/redis.sock: No such file or directory
pytest flags: -m pytest --ignore-glob=tests/test_checkpoint_migration.py --ignore-glob=tests/test_large_cases.py --ignore-glob=tests/test_large_cases_async.py --ignore-glob=tests/test_pregel.py --ignore-glob=tests/test_pregel_async.py -k not\ \(test_remote_graph_basic_invoke\)\ and\ not\ \(test_remote_graph_stream_messages_tuple\)\ and\ not\ \(test_cancel_graph_astream\)\ and\ not\ \(test_cancel_graph_astream_events_v2\)\ and\ not\ \(test_channel_values\)\ and\ not\ \(test_fork_always_re_runs_nodes\)\ and\ not\ \(test_interruption_without_state_updates\)\ and\ not\ \(test_interruption_without_state_updates_async\)\ and\ not\ \(test_invoke_two_processes_in_out_interrupt\)\ and\ not\ \(test_nested_graph_interrupts\)\ and\ not\ \(test_no_modifier_async\)\ and\ not\ \(test_no_modifier\)\ and\ not\ \(test_pending_writes_resume\)\ and\ not\ \(test_remove_message_via_state_update\) --numprocesses=24
ImportError while loading conftest '/build/source/libs/langgraph/tests/conftest.py'.
tests/conftest.py:11: in <module>
    from langgraph.cache.redis import RedisCache
E   ModuleNotFoundError: No module named 'langgraph.cache.redis'
stopping postgresql
waiting for server to shut down....2025-08-26 17:40:41.012 UTC [400] LOG:  received fast shutdown request
2025-08-26 17:40:41.024 UTC [400] LOG:  aborting any active transactions
2025-08-26 17:40:41.026 UTC [400] LOG:  background worker "logical replication launcher" (PID 406) exited with exit code 1
2025-08-26 17:40:41.026 UTC [401] LOG:  shutting down
2025-08-26 17:40:41.036 UTC [401] LOG:  checkpoint starting: shutdown immediate
2025-08-26 17:40:41.452 UTC [401] LOG:  checkpoint complete: wrote 934 buffers (5.7%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.029 s, sync=0.362 s, total=0.427 s; sync files=308, longest=0.009 s, average=0.002 s; distance=4259 kB, estimate=4259 kB; lsn=0/1915748, redo lsn=0/1915748
2025-08-26 17:40:41.459 UTC [400] LOG:  database system is shut down
 done
server stopped</pre>

python313Packages.langgraph
<pre>CREATE ROLE
CREATE DATABASE
starting redis
waiting for redis to be ready
Could not connect to Valkey at /build/run/redis.sock: No such file or directory
pytest flags: -m pytest --ignore-glob=tests/test_checkpoint_migration.py --ignore-glob=tests/test_large_cases.py --ignore-glob=tests/test_large_cases_async.py --ignore-glob=tests/test_pregel.py --ignore-glob=tests/test_pregel_async.py -k not\ \(test_remote_graph_basic_invoke\)\ and\ not\ \(test_remote_graph_stream_messages_tuple\)\ and\ not\ \(test_cancel_graph_astream\)\ and\ not\ \(test_cancel_graph_astream_events_v2\)\ and\ not\ \(test_channel_values\)\ and\ not\ \(test_fork_always_re_runs_nodes\)\ and\ not\ \(test_interruption_without_state_updates\)\ and\ not\ \(test_interruption_without_state_updates_async\)\ and\ not\ \(test_invoke_two_processes_in_out_interrupt\)\ and\ not\ \(test_nested_graph_interrupts\)\ and\ not\ \(test_no_modifier_async\)\ and\ not\ \(test_no_modifier\)\ and\ not\ \(test_pending_writes_resume\)\ and\ not\ \(test_remove_message_via_state_update\) --numprocesses=24
ImportError while loading conftest '/build/source/libs/langgraph/tests/conftest.py'.
tests/conftest.py:11: in <module>
    from langgraph.cache.redis import RedisCache
E   ModuleNotFoundError: No module named 'langgraph.cache.redis'
stopping postgresql
waiting for server to shut down....2025-08-26 17:40:40.800 UTC [400] LOG:  received fast shutdown request
2025-08-26 17:40:40.808 UTC [400] LOG:  aborting any active transactions
2025-08-26 17:40:40.810 UTC [400] LOG:  background worker "logical replication launcher" (PID 406) exited with exit code 1
2025-08-26 17:40:40.810 UTC [401] LOG:  shutting down
2025-08-26 17:40:40.816 UTC [401] LOG:  checkpoint starting: shutdown immediate
2025-08-26 17:40:41.282 UTC [401] LOG:  checkpoint complete: wrote 934 buffers (5.7%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.023 s, sync=0.420 s, total=0.473 s; sync files=308, longest=0.009 s, average=0.002 s; distance=4259 kB, estimate=4259 kB; lsn=0/1915748, redo lsn=0/1915748
2025-08-26 17:40:41.289 UTC [400] LOG:  database system is shut down
 done
server stopped</pre>
