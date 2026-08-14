From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dirsearch: 0.4.3 -> 0.5.0, add top level alias (with toPythonApplication)
Date: Fri, 14 Aug 2026 16:14:44 +0000
Message-ID: <552696.c5295569127@nixpkgs.nixlore.dev>
In-Reply-To: <552696@nixpkgs.nixlore.dev>
References: <552696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552696#issuecomment-5295569127
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552696`
Commit: `15cb21cfb58844172bf818b410099f5bb9deb650`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.dirsearch
- python314Packages.dirsearch

---

python313Packages.dirsearch
<pre>            self.allow_reuse_port and hasattr(socket, &quot;SO_REUSEPORT&quot;)
            and self.address_family in (socket.AF_INET, socket.AF_INET6)
        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/8gg2n5r87vsyy8d78n3s90a9r929c14v-python3-3.13.15/lib/python3.13/socketserver.py:478: PermissionError
=========================== short test summary info ============================
FAILED tests/connection/test_requester.py::TestRequesterPathPreservation::test_sync_requester_appends_base_query - PermissionError: [Errno 1] Operation not permitted
FAILED tests/connection/test_requester.py::TestRequesterPathPreservation::test_sync_requester_preserves_encoded_edge_case_targets - PermissionError: [Errno 1] Operation not permitted
FAILED tests/connection/test_requester.py::TestAsyncRequesterPathPreservation::test_async_requester_appends_base_query - PermissionError: [Errno 1] Operation not permitted
FAILED tests/connection/test_requester.py::TestAsyncRequesterPathPreservation::test_async_requester_preserves_encoded_edge_case_targets - PermissionError: [Errno 1] Operation not permitted
FAILED tests/core/test_importable_api.py::TestImportableAPI::test_from_raw_request_file_uses_absolute_form_target - PermissionError: [Errno 1] Operation not permitted
FAILED tests/core/test_importable_api.py::TestImportableAPI::test_from_raw_request_runs_with_body_and_query - PermissionError: [Errno 1] Operation not permitted
FAILED tests/core/test_importable_api.py::TestImportableAPI::test_python_api_runs_template_wordlist_and_callbacks - PermissionError: [Errno 1] Operation not permitted
FAILED tests/core/test_importable_api.py::TestImportableAPI::test_result_predicate_filters_custom_matches - PermissionError: [Errno 1] Operation not permitted
FAILED tests/core/test_importable_api.py::TestImportableAPI::test_session_factory_customizes_requests - PermissionError: [Errno 1] Operation not permitted
FAILED tests/core/test_importable_api.py::TestImportableAPI::test_two_configs_do_not_leak_state - PermissionError: [Errno 1] Operation not permitted
=========== 10 failed, 178 passed, 4 skipped, 1 deselected in 3.55s ============</pre>

python314Packages.dirsearch
<pre>            self.allow_reuse_port and hasattr(socket, &quot;SO_REUSEPORT&quot;)
            and self.address_family in (socket.AF_INET, socket.AF_INET6)
        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       PermissionError: [Errno 1] Operation not permitted

/nix/store/kmq6qdcg0yq6r4awf02dgq003n42r6zk-python3-3.14.7/lib/python3.14/socketserver.py:478: PermissionError
=========================== short test summary info ============================
FAILED tests/connection/test_requester.py::TestRequesterPathPreservation::test_sync_requester_appends_base_query - PermissionError: [Errno 1] Operation not permitted
FAILED tests/connection/test_requester.py::TestRequesterPathPreservation::test_sync_requester_preserves_encoded_edge_case_targets - PermissionError: [Errno 1] Operation not permitted
FAILED tests/connection/test_requester.py::TestAsyncRequesterPathPreservation::test_async_requester_appends_base_query - PermissionError: [Errno 1] Operation not permitted
FAILED tests/connection/test_requester.py::TestAsyncRequesterPathPreservation::test_async_requester_preserves_encoded_edge_case_targets - PermissionError: [Errno 1] Operation not permitted
FAILED tests/core/test_importable_api.py::TestImportableAPI::test_from_raw_request_file_uses_absolute_form_target - PermissionError: [Errno 1] Operation not permitted
FAILED tests/core/test_importable_api.py::TestImportableAPI::test_from_raw_request_runs_with_body_and_query - PermissionError: [Errno 1] Operation not permitted
FAILED tests/core/test_importable_api.py::TestImportableAPI::test_python_api_runs_template_wordlist_and_callbacks - PermissionError: [Errno 1] Operation not permitted
FAILED tests/core/test_importable_api.py::TestImportableAPI::test_result_predicate_filters_custom_matches - PermissionError: [Errno 1] Operation not permitted
FAILED tests/core/test_importable_api.py::TestImportableAPI::test_session_factory_customizes_requests - PermissionError: [Errno 1] Operation not permitted
FAILED tests/core/test_importable_api.py::TestImportableAPI::test_two_configs_do_not_leak_state - PermissionError: [Errno 1] Operation not permitted
=========== 10 failed, 178 passed, 4 skipped, 1 deselected in 1.70s ============</pre>
