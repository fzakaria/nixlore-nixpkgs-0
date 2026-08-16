From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nemo-relay: init at 0.7.3
Date: Sun, 16 Aug 2026 14:04:31 +0000
Message-ID: <553322.c5307823352@nixpkgs.nixlore.dev>
In-Reply-To: <553322@nixpkgs.nixlore.dev>
References: <553322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553322#issuecomment-5307823352
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553322`
Commit: `872faf980d653b608f84db57122a501a13286f69`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.nemo-relay
- python314Packages.nemo-relay

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.nemo-relay
- python314Packages.nemo-relay

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.nemo-relay
- python314Packages.nemo-relay

---

python313Packages.nemo-relay
<pre>            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        # Since Linux 6.12.9, SO_REUSEPORT is not allowed
        # on other address families than AF_INET/AF_INET6.
        if (
            self.allow_reuse_port and hasattr(socket, &quot;SO_REUSEPORT&quot;)
            and self.address_family in (socket.AF_INET, socket.AF_INET6)
        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/8gg2n5r87vsyy8d78n3s90a9r929c14v-python3-3.13.15/lib/python3.13/socketserver.py:478: PermissionError
=========================== short test summary info ============================
FAILED python/tests/test_observability_plugin.py::TestObservabilityConfigHelpers::test_atof_stream_sink_snapshots_header_env - PermissionError: [Errno 1] Operation not permitted
FAILED python/tests/test_observability_plugin.py::TestObservabilityConfigHelpers::test_atof_stream_sink_dotted_fields_deliver_during_plugin_clear[preserve-expected_data0] - PermissionError: [Errno 1] Operation not permitted
FAILED python/tests/test_observability_plugin.py::TestObservabilityConfigHelpers::test_atof_stream_sink_dotted_fields_deliver_during_plugin_clear[replace_dots-expected_data1] - PermissionError: [Errno 1] Operation not permitted
FAILED python/tests/test_types.py::TestOpenTelemetryTypes::test_subscriber_exports_scope_and_mark_events_end_to_end - PermissionError: [Errno 1] Operation not permitted
FAILED python/tests/test_types.py::TestOpenTelemetryTypes::test_gen_ai_subscriber_exports_standardized_agent_span - PermissionError: [Errno 1] Operation not permitted
FAILED python/tests/test_types.py::TestOpenInferenceTypes::test_subscriber_exports_scope_and_mark_events_end_to_end - PermissionError: [Errno 1] Operation not permitted
=========== 6 failed, 560 passed, 17 skipped, 3 deselected in 11.80s ===========</pre>

python314Packages.nemo-relay
<pre>            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        # Since Linux 6.12.9, SO_REUSEPORT is not allowed
        # on other address families than AF_INET/AF_INET6.
        if (
            self.allow_reuse_port and hasattr(socket, &quot;SO_REUSEPORT&quot;)
            and self.address_family in (socket.AF_INET, socket.AF_INET6)
        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/kmq6qdcg0yq6r4awf02dgq003n42r6zk-python3-3.14.7/lib/python3.14/socketserver.py:478: PermissionError
=========================== short test summary info ============================
FAILED python/tests/test_observability_plugin.py::TestObservabilityConfigHelpers::test_atof_stream_sink_snapshots_header_env - PermissionError: [Errno 1] Operation not permitted
FAILED python/tests/test_observability_plugin.py::TestObservabilityConfigHelpers::test_atof_stream_sink_dotted_fields_deliver_during_plugin_clear[preserve-expected_data0] - PermissionError: [Errno 1] Operation not permitted
FAILED python/tests/test_observability_plugin.py::TestObservabilityConfigHelpers::test_atof_stream_sink_dotted_fields_deliver_during_plugin_clear[replace_dots-expected_data1] - PermissionError: [Errno 1] Operation not permitted
FAILED python/tests/test_types.py::TestOpenTelemetryTypes::test_subscriber_exports_scope_and_mark_events_end_to_end - PermissionError: [Errno 1] Operation not permitted
FAILED python/tests/test_types.py::TestOpenTelemetryTypes::test_gen_ai_subscriber_exports_standardized_agent_span - PermissionError: [Errno 1] Operation not permitted
FAILED python/tests/test_types.py::TestOpenInferenceTypes::test_subscriber_exports_scope_and_mark_events_end_to_end - PermissionError: [Errno 1] Operation not permitted
=========== 6 failed, 560 passed, 17 skipped, 3 deselected in 15.75s ===========</pre>
