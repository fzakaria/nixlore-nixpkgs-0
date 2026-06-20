From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.langgraph
Date: Sat, 20 Jun 2026 14:05:47 +0000
Message-ID: <533624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533624
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Try building python3.13-langgraph with the version from master (which is v1.2.5 which (at the time of writing) is not in nixpkgs-unstable yet)
2. Build fails with the error message below

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

Unsure how to check and what to select as searching for "python313Packages.langgraph" returns an SQL error

### Relevant log output
```
error: Cannot build '/nix/store/w6ms1w5vhr1ijskzi7607lcy99iv5la2-python3.13-langgraph-1.2.5.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/fz5c6nigfz1jffq5g3lx8baghi4xfs31-python3.13-langgraph-1.2.5
         /nix/store/wjapv2njl9z29ni22gf1f4c8ngv3srqq-python3.13-langgraph-1.2.5-dist
       Last 25 log lines:
       >
       > tests/test_stream_subgraph_transformer.py::test_child_finalize_errors_propagate_to_sync_run
       >   /build/source/libs/langgraph/tests/test_stream_subgraph_transformer.py:627: LangChainBetaWarning: The v3 streaming protocol on Pregel is experimental.
       >     run = GraphRunStream(
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > ============================= slowest 5 durations ==============================
       > 1.04s call     tests/test_runtime.py::test_cancel_ainvoke_with_sync_node
       > 1.03s call     tests/test_runtime.py::test_drain_then_cancel_after_graceful_timeout
       > 0.41s call     tests/test_retry.py::test_arun_with_retry_timeout_observer_emits_progress_on_heartbeat
       > 0.33s call     tests/test_retry.py::test_state_graph_add_node_timeout_composes_with_retry
       > 0.30s call     tests/test_retry.py::test_arun_with_retry_observer_emits_finish_before_retry_backoff
       > =========================== short test summary info ============================
       > FAILED tests/test_retry.py::test_error_handler_resumes_after_crash_multiple_nodes - assert 0 == 1
       > ============ 1 failed, 817 passed, 4 skipped, 50 warnings in 26.27s ============
       > stopping postgresql
       > waiting for server to shut down....2026-06-20 13:24:05.679 UTC [442] LOG:  received fast shutdown request
       > 2026-06-20 13:24:05.681 UTC [442] LOG:  aborting any active transactions
       > 2026-06-20 13:24:05.690 UTC [442] LOG:  background worker "logical replication launcher" (PID 448) exited with exit code 1
       > 2026-06-20 13:24:05.692 UTC [443] LOG:  shutting down
       > 2026-06-20 13:24:05.694 UTC [443] LOG:  checkpoint starting: shutdown immediate
       > 2026-06-20 13:24:05.782 UTC [443] LOG:  checkpoint complete: wrote 934 buffers (5.7%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.050 s, sync=0.034 s, total=0.091 s; sync files=308, longest=0.004 s, average=0.001 s; distance=4259 kB, estimate=4259 kB; lsn=0/1915790, redo lsn=0/1915790
       > 2026-06-20 13:24:05.800 UTC [442] LOG:  database system is shut down
       >  done
       > server stopped
       For full logs, run:
         nix log /nix/store/w6ms1w5vhr1ijskzi7607lcy99iv5la2-python3.13-langgraph-1.2.5.drv
error: Cannot build '/nix/store/14w7sa1cfspkkcmn53k00y6w1lnxxya8-python3.13-langchain-1.3.10.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/q8q8gcs77cq1xnvc5dmdrpd796sh9mj2-python3.13-langchain-1.3.10
         /nix/store/ry8wb6qm9gsnjqnymcaivzg42g22b2mm-python3.13-langchain-1.3.10-dist
error: Build failed due to failed dependency
error: Cannot build '/nix/store/127k87i7v7xb01jwf78vw3m1a0hpa3lh-open-webui-0.9.6.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2vcdpxjzj8bpk9i1g2g4z1f4wy92wdbz-open-webui-0.9.6-dist
         /nix/store/siaixawxbclcvhyx26r9nbzpz5lfdkzz-open-webui-0.9.6
error: Cannot build '/nix/store/s4chwja952cqbnwjwacrij9fbwwzb27f-python3.13-langchain-openai-1.3.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ca3wprmmzxpc0rcbh1f93wiv66kwgyyc-python3.13-langchain-openai-1.3.2-dist
         /nix/store/xp3nj6k0c92y294i4wqkrs5bm588hbjp-python3.13-langchain-openai-1.3.2
error: Build failed due to failed dependency
error: Cannot build '/nix/store/scwq4ri13kx71xzdx5h46k9hs7msva7x-unit-open-webui.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/n2bq9mf004ssb5rjxqbiy9zvvqs3f19y-unit-open-webui.service
error: Build failed due to failed dependency
error: Cannot build '/nix/store/m3497j01v219yfxddwkssmf5r5h43dnb-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/96y7ji54w8mrry72nsk2bnzj3fxpw7yi-system-units
error: Build failed due to failed dependency
error: Cannot build '/nix/store/13z8lhhwv4qhyam0ng2sqm28xjlisjkg-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/m09asan8yid94d3ml5j55d794gmw3xpd-etc
error: Build failed due to failed dependency
error: Cannot build '/nix/store/73yrzmy7hnqlb7p0mnvyvcfzhh5628vm-activate.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hgd6zlgcm4406c5i1vhc513sdygrmyij-activate
```
nix log /nix/store/w6ms1w5vhr1ijskzi7607lcy99iv5la2-python3.13-langgraph-1.2.5.drv
```
/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/python.py:166:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

    def test_error_handler_resumes_after_crash_multiple_nodes():
        """When multiple nodes fail in the same superstep and all have error handlers:
        - error handlers start running while other nodes may still be in-flight
        - resuming re-schedules each handler (not re-executes the original nodes)
        """

        class State(TypedDict):
            results: Annotated[list[str], operator.add]

        call_count = {"a": 0, "b": 0, "handler_a": 0, "handler_b": 0}
        handler_a_started = threading.Event()

        def node_a(state: State) -> State:
            call_count["a"] += 1
            raise RuntimeError("a failed")

        def node_b(state: State) -> State:
            call_count["b"] += 1
            # Block until handler_a has started — proves the error handler runs
            # concurrently with in-flight nodes in the same superstep.
            assert handler_a_started.wait(timeout=5), "handler_a never started"
            raise RuntimeError("b failed")

        handler_should_fail = [True]

        def handler_a(state: State, error: NodeError) -> State:
            call_count["handler_a"] += 1
            assert error.node == "a"
            assert "a failed" in str(error.error)
            handler_a_started.set()
            if handler_should_fail[0]:
                raise RuntimeError("handler_a crash")
            return {"results": [f"recovered_a:{error.node}"]}

        def handler_b(state: State, error: NodeError) -> State:
            call_count["handler_b"] += 1
            assert error.node == "b"
            assert "b failed" in str(error.error)
            if handler_should_fail[0]:
                raise RuntimeError("handler_b crash")
            return {"results": [f"recovered_b:{error.node}"]}

        checkpointer = MemorySaver()
        graph = (
            StateGraph(State)
            .add_node("a", node_a, error_handler=handler_a)
            .add_node("b", node_b, error_handler=handler_b)
            .add_edge(START, "a")
            .add_edge(START, "b")
            .compile(checkpointer=checkpointer)
        )

        config = {"configurable": {"thread_id": "t1"}}

        # First invoke: node_a fails immediately -> handler_a starts (sets event) ->
        # node_b unblocks and fails -> handler_b starts -> both handlers crash
        with pytest.raises(RuntimeError):
            graph.invoke({"results": []}, config)

        assert call_count["a"] == 1
        assert call_count["b"] == 1
        assert call_count["handler_a"] == 1
>       assert call_count["handler_b"] == 1
E       assert 0 == 1
```
### Additional context

_No response_

### System metadata

[~] <> * nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/3a2vdn5i7vd2wl654xs8nb52jf1v6cbh-source`

### Notify maintainers

@sarahec

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/533624
