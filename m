From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fireworks-ai: 1.2.0 -> 1.2.6
Date: Tue, 28 Jul 2026 16:12:42 +0000
Message-ID: <546720.c5106715748@nixpkgs.nixlore.dev>
In-Reply-To: <546720@nixpkgs.nixlore.dev>
References: <546720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546720#issuecomment-5106715748
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546720 --checkout commit`
Commit: `6c47178f360ee91c560c0d64897e0b400ddcda00`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.fireworks-ai
- python313Packages.langchain-fireworks
- python314Packages.fireworks-ai
- python314Packages.langchain-fireworks

---

python313Packages.fireworks-ai
<pre>DEBUG    fireworks._base_client:_base_client.py:1616 Sending HTTP Request: POST http://127.0.0.1:4010/v1/chat/completions
DEBUG    fireworks._base_client:_base_client.py:1654 HTTP Response: POST http://127.0.0.1:4010/v1/chat/completions &quot;500 Internal Server Error&quot; Headers({})
DEBUG    fireworks._base_client:_base_client.py:1666 Encountered httpx.HTTPStatusError
Traceback (most recent call last):
  File &quot;/nix/store/n5d9ljnhjljf79mz1ihwxl9jplwn91wl-python3.13-fireworks-ai-1.2.4/lib/python3.13/site-packages/fireworks/_base_client.py&quot;, line 1664, in request
    response.raise_for_status()
    ~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/vgri1w6vfykgskf3d1sc2vkr4000cl7b-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_models.py&quot;, line 829, in raise_for_status
    raise HTTPStatusError(message, request=request, response=self)
httpx.HTTPStatusError: Server error &#x27;500 Internal Server Error&#x27; for url &#x27;http://127.0.0.1:4010/v1/chat/completions&#x27;
For more information check: https://developer.mozilla.org/en-US/docs/Web/HTTP/Status/500
DEBUG    fireworks._base_client:_base_client.py:804 Retrying due to status code 500
DEBUG    fireworks._base_client:_base_client.py:1703 1 retry left
INFO     fireworks._base_client:_base_client.py:1708 Retrying request to /v1/chat/completions in 0.100000 seconds
DEBUG    fireworks._base_client:_base_client.py:484 Request options: {&#x27;method&#x27;: &#x27;post&#x27;, &#x27;url&#x27;: &#x27;/v1/chat/completions&#x27;, &#x27;headers&#x27;: {&#x27;x-stainless-retry-count&#x27;: &#x27;42&#x27;, &#x27;X-Stainless-Raw-Response&#x27;: &#x27;raw&#x27;}, &#x27;files&#x27;: None, &#x27;idempotency_key&#x27;: &#x27;stainless-python-retry-8a71ce24-147c-45e6-a834-207665aad952&#x27;, &#x27;content&#x27;: None, &#x27;json_data&#x27;: {&#x27;messages&#x27;: [{&#x27;role&#x27;: &#x27;role&#x27;}], &#x27;model&#x27;: &#x27;model&#x27;}}
DEBUG    fireworks._base_client:_base_client.py:1616 Sending HTTP Request: POST http://127.0.0.1:4010/v1/chat/completions
DEBUG    fireworks._base_client:_base_client.py:1654 HTTP Response: POST http://127.0.0.1:4010/v1/chat/completions &quot;200 OK&quot; Headers({})
=========================== short test summary info ============================
FAILED tests/test_client.py::TestAsyncFireworks::test_overwrite_retry_count_header[4] - pytest.PytestUnraisableExceptionWarning: Exception ignored in: &lt;function Cl...
================= 1 failed, 493 passed, 2230 skipped in 11.71s =================</pre>

python314Packages.fireworks-ai
<pre>         ~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/0788rbnl2p558jnyjlm2s2f9r5sxpq3h-python3-3.14.6/lib/python3.14/contextlib.py&quot;, line 162, in __exit__
    self.gen.throw(value)
    ~~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/8xjmp2i4pam71vqjvwl8l7irlfz3lfzp-python3.14-respx-0.23.1/lib/python3.14/site-packages/respx/router.py&quot;, line 269, in resolver
    raise error.origin from error
  File &quot;/nix/store/8xjmp2i4pam71vqjvwl8l7irlfz3lfzp-python3.14-respx-0.23.1/lib/python3.14/site-packages/respx/models.py&quot;, line 341, in _call_side_effect
    result: RouteResultTypes = effect(request, **kwargs)
                               ~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/var/nix/b/1iscb4ih6fip6d6i9i83l2dw4d/source/tests/test_client.py&quot;, line 1893, in retry_handler
    raise RuntimeError(&quot;oops&quot;)
RuntimeError: oops
DEBUG    fireworks._base_client:_base_client.py:1703 1 retry left
INFO     fireworks._base_client:_base_client.py:1708 Retrying request to /v1/chat/completions in 0.100000 seconds
DEBUG    fireworks._base_client:_base_client.py:484 Request options: {&#x27;method&#x27;: &#x27;post&#x27;, &#x27;url&#x27;: &#x27;/v1/chat/completions&#x27;, &#x27;headers&#x27;: {&#x27;X-Stainless-Raw-Response&#x27;: &#x27;raw&#x27;}, &#x27;files&#x27;: None, &#x27;idempotency_key&#x27;: &#x27;stainless-python-retry-e45853c1-d5e5-403c-8708-9c93c7110edf&#x27;, &#x27;content&#x27;: None, &#x27;json_data&#x27;: {&#x27;messages&#x27;: [{&#x27;role&#x27;: &#x27;role&#x27;}], &#x27;model&#x27;: &#x27;model&#x27;}}
DEBUG    fireworks._base_client:_base_client.py:1616 Sending HTTP Request: POST http://127.0.0.1:4010/v1/chat/completions
DEBUG    fireworks._base_client:_base_client.py:1654 HTTP Response: POST http://127.0.0.1:4010/v1/chat/completions &quot;200 OK&quot; Headers({})
=========================== short test summary info ============================
FAILED tests/test_client.py::TestAsyncFireworks::test_retries_taken[exception-4] - pytest.PytestUnraisableExceptionWarning: Exception ignored while calling de...
================= 1 failed, 493 passed, 2230 skipped in 11.71s =================</pre>
